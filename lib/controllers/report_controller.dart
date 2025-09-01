import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vms_new/models/report.dart';
import 'package:vms_new/models/user_model.dart';

import '../services/api_provider.dart';

class ReportController extends GetxController {
  final filter = ReportFilter().obs;
  final rows = <Report>[].obs;
  final loading = false.obs;
  var reports = <dynamic>[].obs; // holds list of reports
  var isLoading = false.obs;
  var errorMessage = "".obs;
  var isExporting = false.obs; // Add loading state for export
  var officers = <UserModel>[].obs; // List of officers for dropdown

  @override
  void onInit() {
    super.onInit();
    fetchOfficers(); // Fetch officers for dropdown
    getReports(); // <-- API call when controller initializes
  }

  void setFilter(ReportFilter f) {
    filter.value = f;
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

  var lastResponse = {}.obs;

  Future<void> getReports() async {
    try {
      loading.value = true;
      rows.clear();

      final res = await ApiProvider.fetchReports(
        from: filter.value.fromDate,
        to: filter.value.toDate,
        officer: filter.value.officerName,
        department: filter.value.department,
        organization: filter.value.organization,
      );

      lastResponse.value = res; // �� save for debugging

      if (res["success"] == true) {
        final list = res["data"]["data"] as List;
        rows.value = list.map((e) => Report.fromJson(e)).toList();
      }
    } catch (e) {
      debugPrint('Error fetching reports: $e');
      Get.snackbar("Error", "$e");
    } finally {
      loading.value = false;
    }
  }

  Future<String?> downloadReportsCsv() async {
    try {
      isExporting.value = true;

      // Step 1: Handle permissions for Android
      if (Platform.isAndroid) {
        bool hasPermission = await _requestStoragePermissions();
        if (!hasPermission) {
          Get.snackbar(
            "Permission Required",
            "Storage permission is needed to download reports. Please grant permission in settings.",
            backgroundColor: Colors.orange,
            colorText: Colors.white,
            duration: const Duration(seconds: 5),
            mainButton: TextButton(
              onPressed: () => openAppSettings(),
              child: const Text("Open Settings",
                  style: TextStyle(color: Colors.white)),
            ),
          );
          return null;
        }
      }

      // Step 2: Get appropriate directory
      Directory? dir = await _getDownloadDirectory();
      if (dir == null) {
        Get.snackbar(
          "Error",
          "Could not access download directory",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return null;
      }

      // Step 3: Generate filename with timestamp
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final filename = "reports_${timestamp}.csv";

      // Step 4: Get CSV bytes from API
      final bytes = await ApiProvider.exportReportsCsv();

      // Step 5: Write file
      final file = File("${dir.path}/$filename");
      await file.writeAsBytes(bytes);

      // Step 6: Show success message
      Get.snackbar(
        "Export Successful",
        "Reports exported to: ${file.path}",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );

      return file.path;
    } catch (e) {
      debugPrint('Export error: $e');
      Get.snackbar(
        "Export Failed",
        "Failed to export CSV: ${e.toString()}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
      return null;
    } finally {
      isExporting.value = false;
    }
  }

  // Helper method to request storage permissions
  Future<bool> _requestStoragePermissions() async {
    try {
      // Check current permission status
      PermissionStatus status = await Permission.storage.status;

      if (status.isGranted) {
        return true;
      }

      // Request permission
      status = await Permission.storage.request();

      if (status.isGranted) {
        return true;
      }

      // If still not granted, try requesting manage external storage (for Android 11+)
      if (Platform.isAndroid) {
        status = await Permission.manageExternalStorage.request();
        return status.isGranted;
      }

      return false;
    } catch (e) {
      debugPrint('Permission request error: $e');
      return false;
    }
  }

  // Helper method to get download directory
  Future<Directory?> _getDownloadDirectory() async {
    try {
      if (Platform.isAndroid) {
        // Try multiple approaches for Android
        List<String> possiblePaths = [
          "/storage/emulated/0/Download",
          "/storage/emulated/0/Downloads",
          "/sdcard/Download",
          "/sdcard/Downloads",
        ];

        for (String path in possiblePaths) {
          try {
            Directory dir = Directory(path);
            if (await dir.exists()) {
              return dir;
            }
          } catch (e) {
            debugPrint('Failed to access $path: $e');
            continue;
          }
        }

        // Fallback to app documents directory
        return await getApplicationDocumentsDirectory();
      } else if (Platform.isIOS) {
        return await getApplicationDocumentsDirectory();
      }

      return null;
    } catch (e) {
      debugPrint('Error getting download directory: $e');
      return null;
    }
  }
}

class ReportFilter {
  final String? fromDate;
  final String? toDate;
  final String? officerName;
  final String? department;
  final String? organization;

  ReportFilter({
    this.fromDate,
    this.toDate,
    this.officerName,
    this.department,
    this.organization,
  });
}
