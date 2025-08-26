import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/models/staff_model.dart';
import 'package:vms_new/services/api_provider.dart';
import '../models/user_model.dart';

class UserController extends GetxController {
  final users = <UserModel>[].obs;
  final loading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllUsers();
  }

  var isLoading = false.obs;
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
      isLoading.value = true;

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
        fetchAllUsers();
        Get.back(result: true);

        Get.snackbar("Success", "User added successfully");
      } else {
        Get.snackbar("Error", "Failed to add user");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  var isLoadingetUser = false.obs;
  var userList = <UserModel>[].obs;
  var errorMessage = ''.obs;
  var isUpdating = false.obs;
  var updateMessage = "".obs;

  Future<void> fetchAllUsers() async {
    try {
      isLoading(true);
      var data = await ApiProvider.getAllUsers();
      if (data.isNotEmpty) {
        users.assignAll(data);
      } else {
        errorMessage("No users found");
      }
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateUser(int userId, Map<String, dynamic> userData) async {
    try {
      isUpdating.value = true;
      updateMessage.value = "";

      final response = await ApiProvider.updateUser(userId, userData);
      debugPrint('response: $response');

      if (response["success"] == true) {
        Get.back();
        updateMessage.value =
            response["message"] ?? "User updated successfully";
        // Show GetX snackbar
        Get.snackbar(
          "Success", // Title
          updateMessage.value, // Message
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade400,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          borderRadius: 8,
          duration: const Duration(seconds: 3),
        );
      } else {
        updateMessage.value =
            "Failed: ${response["message"] ?? "Unknown error"}";
      }
    } catch (e) {
      updateMessage.value = "Error: $e";
    } finally {
      isUpdating.value = false;
    }
  }

  var isDeleting = false.obs;
  var deleteMessage = "".obs;

  Future<void> deleteUser(int userId) async {
    try {
      isDeleting.value = true;
      deleteMessage.value = "";

      final response = await ApiProvider.deleteUser(userId);

      if (response["success"] == true) {
        deleteMessage.value =
            response["message"] ?? "User deleted successfully";
        // Optionally refresh user list
        await fetchAllUsers();
      } else {
        deleteMessage.value =
            "Failed: ${response["message"] ?? "Unknown error"}";
      }
    } catch (e) {
      deleteMessage.value = "Error: $e";
    } finally {
      isDeleting.value = false;
    }
  }
}
