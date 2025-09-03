import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/visit_log_model.dart';
import '../models/user_model.dart';
import '../services/api_provider.dart';

class VisitorLogsController extends GetxController {
  var logs = <VisitLogModel>[].obs;
  var filteredLogs = <VisitLogModel>[].obs;
  var isLoading = false.obs;
  var officers = <UserModel>[].obs;

  // filters
  DateTimeRange? dateRange;
  String? officerFilter;
  String? statusFilter;

  var sortAsc = true.obs;
  var currentPage = 1.obs;
  final int pageSize = 10;

  @override
  void onInit() {
    super.onInit();
    fetchLogs();
    fetchOfficers();
  }

  Future<void> fetchLogs() async {
    isLoading.value = true;
    final result = await ApiProvider.getVisitLogs();
    logs.assignAll(result);
    applyFilters();
    isLoading.value = false;
  }

  Future<void> fetchOfficers() async {
    try {
      final response = await ApiProvider.getAllUsers();
      // Filter to get only officers (non-admin users)
      officers.value = response.where((user) => user.role != 'admin').toList();
    } catch (e) {
      debugPrint('Error fetching officers: $e');
    }
  }

  void applyFilters() {
    var temp = List<VisitLogModel>.from(logs);

    if (dateRange != null) {
      temp = temp
          .where((log) =>
              log.checkInTime.isAfter(dateRange!.start) &&
              log.checkInTime.isBefore(dateRange!.end))
          .toList();
    }

    if (officerFilter != null && officerFilter!.isNotEmpty) {
      temp = temp.where((log) => log.officer == officerFilter).toList();
    }

    if (statusFilter != null && statusFilter!.isNotEmpty) {
      temp = temp.where((log) => log.status == statusFilter).toList();
    }

    // sorting by check-in time
    temp.sort((a, b) => sortAsc.value
        ? a.checkInTime.compareTo(b.checkInTime)
        : b.checkInTime.compareTo(a.checkInTime));

    // pagination
    final start = (currentPage.value - 1) * pageSize;
    final end =
        (start + pageSize) > temp.length ? temp.length : (start + pageSize);
    filteredLogs.assignAll(temp.sublist(start, end));
  }

  void setOfficerFilter(String? officerId) {
    officerFilter = officerId;
    currentPage.value = 1; // Reset to first page when filter changes
    applyFilters();
  }

  void setStatusFilter(String? status) {
    statusFilter = status;
    currentPage.value = 1; // Reset to first page when filter changes
    applyFilters();
  }

  void setDateRange(DateTimeRange? range) {
    dateRange = range;
    currentPage.value = 1; // Reset to first page when filter changes
    applyFilters();
  }

  void clearFilters() {
    dateRange = null;
    officerFilter = null;
    statusFilter = null;
    currentPage.value = 1;
    applyFilters();
  }

  void nextPage() {
    currentPage.value++;
    applyFilters();
  }

  void prevPage() {
    if (currentPage.value > 1) {
      currentPage.value--;
      applyFilters();
    }
  }

  void addNotes(String id, String notes) {
    final index = logs.indexWhere((l) => l.id == id);
    if (index != -1) {
      logs[index] = logs[index].copyWith(notes: notes);
      applyFilters();
    }
  }

  void checkoutVisitor(String id) {
    final index = logs.indexWhere((l) => l.id == id);
    if (index != -1) {
      logs[index] = logs[index].copyWith(
        checkoutTime: DateTime.now(),
        status: "completed",
      );
      applyFilters();
    }
  }

  void resendSms(String id) {
    ApiProvider.sendSmsReceipt(id);
  }
}
