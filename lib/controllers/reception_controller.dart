import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vms_new/models/user_model.dart';
import '../../services/api_provider.dart';
import '../../services/token_service.dart';
import '../models/reception_visitors_model.dart' as reception;

class ReceptionController extends GetxController {
  var currentToken = ''.obs;
  var nextToken = ''.obs;
  var adminMessage = 'Welcome to Visitor Management System'.obs;
  var isLoading = false.obs;
  var selectedTab = "pending".obs;

  /// reactive lists used by UI
  final pendingVisitors = <Token>[].obs; // waiting tokens
  final inProgressVisitors = <Token>[].obs;
  final completedVisitors = <Token>[].obs;
  var visitorLogs = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSelectedOfficer();
    fetchAllUsers();
  }
  Future<void> triggerQueueDelay({
    required String criteria,
    required int delayMinutes,
    required String message,
  }) async {
    isLoading.value = true;

    // Build default message if none provided
    final selected =
        users.firstWhereOrNull((u) => u.id == officerId.value);
    final officerName = selected?.name ?? 'selected officer';
    final composed =
        (message.trim().isNotEmpty)
            ? message.trim()
            : "Queue for $officerName delayed for $delayMinutes minute${delayMinutes == 1 ? '' : 's'}";

    final res = await ApiProvider.triggerQueueDelay(
      criteria: criteria,
      delayMinutes: delayMinutes,
      message: composed,
    );

    // Update the dashboard message right away
    adminMessage.value = composed;

    // Refresh dashboard after update
    await loadDashboard();
    isLoading.value = false;

    Get.snackbar("Queue Updated", res["status"] ?? "Delay applied");
  }
  Future<void> handleLogout() async {
    final success = await ApiProvider().logout();
    if (success) {
      Get.offAllNamed('/login'); // go back to login screen
    } else {
      Get.snackbar("Error", "Logout failed. Try again.");
    }
  }

 
  void markVIP(String token) {
    Get.snackbar("VIP Assigned", "Token $token is now VIP");
  }

  void updateAdminMessage(String newMsg) {
    adminMessage.value = newMsg;
  }

  void exportVisitorLogs() {
    print("📑 Exported Visitor Logs: ${visitorLogs.length} entries");
    Get.snackbar("Export Success", "Visitor logs exported (mock)");
  }

  checkInVisitor() {
    Get.toNamed('/checkin');
  }

  gotoVisitor() {
    Get.toNamed('/view-visitors');
    loadDashboard();
  }

  // ✅ Load saved officerId
  Future<void> loadSelectedOfficer() async {
    final prefs = await SharedPreferences.getInstance();
    officerId.value = prefs.getInt('selectedOfficerId') ?? 0;
    debugPrint("🔄 Loaded officerId from SharedPreferences: ${officerId.value}");
  }

  // ✅ Save officerId when changed
  Future<void> saveSelectedOfficer(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('selectedOfficerId', id);
    officerId.value = id;
    debugPrint("💾 Saved officerId to SharedPreferences: $id");
  }

  final users = <UserModel>[].obs;
  var errorMessage = ''.obs;
  // Officer selection
  final officerId = 0.obs;
  final errorOfficer = ''.obs;

  Future<void> fetchAllUsers() async {
    try {
      isLoading(true);
      var data = await ApiProvider.getAllUsers();
      if (data.isNotEmpty) {
        var filtered = data.where((u) => u.role != 'admin').toList();
        if (filtered.isNotEmpty) {
          users.assignAll(filtered);

          // ✅ Restore saved officerId if valid, else pick first
          if (officerId.value == 0 ||
              !filtered.any((u) => u.id == officerId.value)) {
            officerId.value = filtered.first.id;
            saveSelectedOfficer(officerId.value);
          }

          // Load dashboard data for the selected officer
          await loadDashboard();
        } else {
          errorMessage("No users found");
        }
      } else {
        errorMessage("No users found");
      }
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }

  // When officer is changed in dropdown
  void onOfficerChanged(int id) {
    officerId.value = id;
    saveSelectedOfficer(id);
    // Reload dashboard data for the selected officer
    loadDashboard();
  }

  var dashboardData = Rxn<reception.ReceptionVisitorsModel>();

  Future<void> loadDashboard() async {
    try {
      isLoading.value = true;
      final data = await ApiProvider.getRecVisitors(officerId: officerId.value);
      dashboardData.value = data;
      
      // Update current and next token from officer data
      if (data != null && data.data.officerTokens.isNotEmpty) {
        final currentOfficer = data.data.officerTokens
            .where((officer) => officer.officerId == officerId.value)
            .firstOrNull;
        
        if (currentOfficer != null) {
          currentToken.value = currentOfficer.currentToken?.toString() ?? '';
          nextToken.value = currentOfficer.nextToken?.toString() ?? '';
        }
      }
      
      debugPrint('Dashboard loaded successfully');
    } catch (e) {
      print("Error loading dashboard: $e");
      Get.snackbar("Error", "Failed to load dashboard data");
    } finally {
      isLoading.value = false;
    }
  }

  // Get current officer's token data
  reception.OfficerToken? getCurrentOfficerData() {
    if (dashboardData.value == null) return null;
    
    return dashboardData.value!.data.officerTokens
        .where((officer) => officer.officerId == officerId.value)
        .firstOrNull;
  }

  // Get token counts
  Map<String, int> getTokenCounts() {
    if (dashboardData.value == null) {
      return {'pending': 0, 'checkedIn': 0, 'checkedOut': 0};
    }
    
    return {
      'pending': dashboardData.value!.counts.pending,
      'checkedIn': dashboardData.value!.counts.checkedIn,
      'checkedOut': dashboardData.value!.counts.checkedOut,
    };
  }
}
