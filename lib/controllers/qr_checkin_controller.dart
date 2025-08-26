import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/visitor_model.dart';
import '../services/api_provider.dart';
import '../services/notification_service.dart';

class QrCheckinController extends GetxController {
  final String qrData;
  QrCheckinController(this.qrData);

  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final category = ''.obs;
  final reason = ''.obs;
  final photo = Rx<File?>(null);

  final errorName = ''.obs;
  final errorMobile = ''.obs;
  final errorCategory = ''.obs;
  final errorReason = ''.obs;
  final errorPhoto = ''.obs;

  final isLoading = false.obs;

  final ApiProvider _apiProvider = ApiProvider();
  final categories = ["Visitor", "Vendor", "VIP"];
  final reasons = ApiProvider.reasons;

  Future<void> capturePhoto() async {
    final picker = ImagePicker();
    final picked =
        await picker.pickImage(source: ImageSource.camera, imageQuality: 60);
    if (picked != null) {
      photo.value = File(picked.path);
      errorPhoto.value = '';
    }
  }

  Future<void> submit() async {
    errorName.value = '';
    errorMobile.value = '';
    errorCategory.value = '';
    errorReason.value = '';
    errorPhoto.value = '';

    if (nameCtrl.text.trim().isEmpty) {
      errorName.value = "Name required";
    }
    if (mobileCtrl.text.trim().isEmpty) {
      errorMobile.value = "Mobile required";
    } else if (!GetUtils.isNumericOnly(mobileCtrl.text) ||
        mobileCtrl.text.length < 10) {
      errorMobile.value = "Invalid mobile number";
    }
    if (category.value.isEmpty) {
      errorCategory.value = "Select category";
    }
    if (reason.value.isEmpty) {
      errorReason.value = "Select reason";
    }
    if (photo.value == null) {
      errorPhoto.value = "Capture photo required";
    }

    if (errorName.isNotEmpty ||
        errorMobile.isNotEmpty ||
        errorCategory.isNotEmpty ||
        errorReason.isNotEmpty ||
        errorPhoto.isNotEmpty) {
      return;
    }

    isLoading.value = true;
    final visitor = await _apiProvider.createVisitor(
      name: nameCtrl.text.trim(),
      mobile: mobileCtrl.text.trim(),
      category: category.value,
      reason: reason.value,
      photoPath: photo.value!.path,
    );
    isLoading.value = false;

    // Mock SMS
    // NotificationService.sendSmsMock(
    //     visitor.mobile, "QR Check-in successful. Token: ${visitor.token}");

    Get.snackbar(
        "Success", "Your check-in is complete! Token: ${visitor.token}");
    Get.back(); // pop back after success
  }
}
