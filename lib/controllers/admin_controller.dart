import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/models/dashboard_summary.dart';
import '../models/staff_model.dart';
import '../models/visitor_model.dart';
import '../models/user_model.dart';
import '../services/api_provider.dart';
import '../services/notification_service.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AdminDashboardController extends GetxController {
  var totalPending = 0.obs;
  var totalCheckedIn = 0.obs;
  var totalCheckedOut = 0.obs;
  var visitorsToday = <VisitorModel>[].obs;
  // var pendingVisitors = <VisitorModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTodaysVisitors();
    fetchPendingVisitors();
    fetchDashboardSummary();
    fetchOfficers();
  }

  var dashboardSummary = Rxn<DashboardSummary>();
  var isDashboardLoading = false.obs;
  var dashboardError = ''.obs;
  var visitors = <VisitorModel>[].obs;
  var errorMessage = ''.obs;
  var pendingVisitors = <VisitorModel>[].obs;
  var officers = <UserModel>[].obs;
  final ApiProvider _apiProvider = ApiProvider();

  Future<void> handleLogout() async {
    final success = await ApiProvider().logout();
    if (success) {
      Get.offAllNamed('/login'); // go back to login screen
    } else {
      Get.snackbar("Error", "Logout failed. Try again.");
    }
  }

  Future<void> fetchTodaysVisitors() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final response = await _apiProvider.getTodaysVisitors();
      visitors.value = response;
      debugPrint('visitors.value: ${visitors.value.toList()}');
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchPendingVisitors() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final response = await _apiProvider.getPendingVisitors();
      pendingVisitors.value = response; // ✅ assigning to pendingVisitors
      debugPrint('pending visitors: ${pendingVisitors.toList()}');
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchDashboardSummary() async {
    try {
      isDashboardLoading.value = true;
      dashboardError.value = '';
      final response = await _apiProvider.getDashboardSummary();
      if (response.status) {
        dashboardSummary.value = response.data;
        debugPrint('dashboardSummary.value: ${dashboardSummary.value}');
      } else {
        dashboardError.value = response.message;
      }
    } catch (e) {
      dashboardError.value = e.toString();
    } finally {
      isDashboardLoading.value = false;
    }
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

  String getOfficerName(int officerId) {
    try {
      final officer = officers.firstWhere((officer) => officer.id == officerId);
      return officer.name;
    } catch (e) {
      return 'Officer #$officerId';
    }
  }

  void approveVisitor(VisitorModel visitor, String message) async {
    await ApiProvider.respondToVisitor(visitor.token.toString(), true, message);
    // NotificationService.sendSmsMock(
    //     visitor.mobile, "Your visit has been approved. Message: $message");

    Fluttertoast.showToast(msg: "Visitor approved");
  }

  void rejectVisitor(VisitorModel visitor, String message) async {
    await ApiProvider.respondToVisitor(
        visitor.token.toString(), false, message);
    // NotificationService.sendSmsMock(
    //     visitor.mobile, "Your visit has been rejected. Message: $message");
    // fetchDashboardData();
    Fluttertoast.showToast(msg: "Visitor rejected");
  }

  void markCheckout(VisitorModel visitor) async {
    // visitor.checkoutTime = DateTime.now();
    // final start = visitor.checkInTime ?? DateTime.now();
    // visitor.meetingDuration = DateTime.now().difference(start);
    // Fluttertoast.showToast(
    //     msg: "Checkout recorded for ${visitor.name} (${visitor.token})");
    // fetchDashboardData();
  }

  var isLoadingAddStaff = false.obs;
  var staffUsers = <StaffUserModel>[].obs;
  final ApiProvider apiProvider = ApiProvider();

  /// Add New Staff User
  Future<void> addStaffUser({
    required String name,
    required String email,
    required String mobile,
    required String role,
    required String department,
    required String password,
  }) async {
    try {
      isLoadingAddStaff.value = true;

      final newUser = await apiProvider.addStaffUser(
        name: name,
        email: email,
        mobile: mobile,
        role: role,
        department: department,
        password: password,
      );

      if (newUser != null) {
        // Add to local observable list
        staffUsers.add(newUser);

        // Store in SharedPref (optional)
        // await SharedPrefService.saveStaffUser(newUser);

        Get.snackbar("Success", "User added successfully");
      } else {
        Get.snackbar("Error", "Failed to add user");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingAddStaff.value = false;
    }
  }
}
