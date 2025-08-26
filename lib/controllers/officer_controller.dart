import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/officer_dashboard_model.dart';
import '../services/token_service.dart';
import '../services/api_provider.dart';

class OfficerController extends GetxController {
  final TokenService _tokenService = TokenService();
  final ApiProvider _api = ApiProvider();
  var selectedTab = "pending".obs;

  /// reactive lists used by UI
  final pendingVisitors = <Token>[].obs; // waiting tokens
  final inProgressVisitors = <Token>[].obs;
  final completedVisitors = <Token>[].obs;

  /// optional admin message for display
  final adminMessage = ''.obs;

  /// track when a token was promoted to inProgress (to compute meeting duration)
  final Map<int, DateTime> _inProgressStart = {};

  @override
  void onInit() {
    super.onInit();
    _refreshFromService();
    // fetchVisitors();
    loadDashboard();
  }

  var dashboardData = Rxn<OfficerDashboardModel>();

  Future<void> loadDashboard() async {
    try {
      isLoading.value = true;
      final data = await ApiProvider.getOfficerDashboard();
      dashboardData.value = data;
      debugPrint('dashboardData.value: ${dashboardData.value}');
    } catch (e) {
      print("Error loading dashboard: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> handleLogout() async {
    final success = await ApiProvider().logout();
    if (success) {
      Get.offAllNamed('/login'); // go back to login screen
    } else {
      Get.snackbar("Error", "Logout failed. Try again.");
    }
  }

  /// Refresh local lists from TokenService
  void _refreshFromService() {
    final all = _tokenService.getAllTokens();
    pendingVisitors.assignAll(all.where((t) => t.status == 'waiting').toList());
    inProgressVisitors
        .assignAll(all.where((t) => t.status == 'inProgress').toList());
    completedVisitors
        .assignAll(all.where((t) => t.status == 'completed').toList());
    // fetchVisitors();
    loadDashboard();
  }

  /// Accept visitor: sets inProgress and optionally send a message
  Future<void> acceptVisitor({
    required Token token,
    required String message,
  }) async {
    try {
      // call backend mock
      await ApiProvider.respondToVisitor(token.id as String, true, message);

      // set token in progress in token service
      _tokenService.setTokenInProgress(token.id);

      // record start time for meeting duration
      _inProgressStart[token.id] = DateTime.now();

      _refreshFromService();
      Get.snackbar('Accepted', 'Visitor ${token.visitor.name} accepted');
    } catch (e) {
      Get.snackbar('Error', 'Failed to accept visitor: $e');
    }
  }

  /// Manual helper to set a token in progress (e.g., accept without a message)
  void setTokenInProgress(int tokenId) {
    _tokenService.setTokenInProgress(tokenId);
    _inProgressStart[tokenId] = DateTime.now();
    _refreshFromService();
  }

  var visitors = <VisitorNewModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  var error = "".obs;
  Future<void> updateStatus(int visitorId, String status) async {
    try {
      isLoading.value = true;
      error.value = "";

      final response = await ApiProvider.updateVisitorStatus(
        visitorId: visitorId,
        status: status,
      );

      // ✅ success message
      Get.snackbar("Success", response["message"] ?? "Status updated");
      loadDashboard();
    } catch (e) {
      error.value = e.toString();
      Get.snackbar("Error", error.value);
    } finally {
      isLoading.value = false;
    }
  }

  var apiResponse = {}.obs;
  Future<void> checkoutVisitor(int id) async {
    try {
      isLoading.value = true;
      final res = await ApiProvider.checkoutVisitor(visitorId: id);
      apiResponse.value = res;
      Get.snackbar("Success", res["message"]);
      loadDashboard();
    } catch (e) {
      print('Error checking out visitor: $e');
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
