import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../routes/app_pages.dart';
import '../services/api_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginController extends GetxController {
  var showPassword = false.obs;

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final role = ''.obs;

  final isLoading = false.obs;
  final errorEmail = ''.obs;
  final errorPassword = ''.obs;
  final errorRole = ''.obs;
  final loginError = ''.obs;

  final ApiProvider _apiProvider = ApiProvider();
  final SharedPreferences prefs = Get.find();

  final roles = ["Admin", "Officer", "Receptionist"];

  Future<void> login() async {
    debugPrint('errorRole.value: ${role.value}');
    // Reset errors
    errorEmail.value = '';
    errorPassword.value = '';
    errorRole.value = '';

    loginError.value = '';

    // Validation
    if (emailCtrl.text.isEmpty) {
      errorEmail.value = "Email is required";
    } else if (!GetUtils.isEmail(emailCtrl.text.trim())) {
      errorEmail.value = "Enter valid email";
    }

    if (passwordCtrl.text.isEmpty) {
      errorPassword.value = "Password is required";
    }

    if (role.value.isEmpty) {
      errorRole.value = "Select a role";
    }

    if (errorEmail.isNotEmpty ||
        errorPassword.isNotEmpty ||
        errorRole.isNotEmpty) {
      return;
    }

    isLoading.value = true;

    try {
      final loginResponse = await _apiProvider.login(
        login: emailCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
        role: role.value
            .toLowerCase(), // ensure role matches API ('admin','officer','receptionist')
      );

      isLoading.value = false;

      if (loginResponse != null) {
        // Save user & token in SharedPreferences
        await prefs.setString("user", jsonEncode(loginResponse.user.toJson()));
        await prefs.setString("token", loginResponse.token);
        await prefs.setString("role", loginResponse.user.role);
        // ✅ Print token and role here
        debugPrint("✅ Token: ${loginResponse.token}");
        debugPrint("✅ Role: ${loginResponse.user.role}");
        // Navigate based on role
        switch (loginResponse.user.role.toLowerCase()) {
          case "officer":
            Get.offAllNamed(Routes.OFFICER_DASHBOARD);
            break;
          case "receptionist":
            Get.offAllNamed(Routes.RECEPTIONIST_DASHBOARD);
            break;
          case "admin":
            Get.offAllNamed(Routes.ADMIN_DASHBOARD);
            break;
          default:
            loginError.value = "Unknown role";
            Fluttertoast.showToast(
                gravity: ToastGravity.BOTTOM, msg: "Unknown role");
        }
      } else {
        loginError.value = "Invalid credentials or role";
        Fluttertoast.showToast(msg: "Login failed!");
      }
    } catch (e) {
      isLoading.value = false;
      loginError.value = "An error occurred: $e";
      Fluttertoast.showToast(msg: "Login failed!");
    }
  }
}
