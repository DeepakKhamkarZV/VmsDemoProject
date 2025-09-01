import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/user_model.dart';
import '../models/visitor_model.dart';
import '../services/api_provider.dart';
import 'package:printing/printing.dart';
import 'package:pdf/widgets.dart' as pw;

class CheckinController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    fetchAllUsers();
    // _loadTokens();
  }

  // Controllers for TextFields
  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final companyCtrl = TextEditingController();
  final purposeCtrl = TextEditingController();

  // Officer selection
  final officerId = 0.obs;
  final officers = <OfficerModel>[].obs;

  // Photo & ID
  final photo = Rx<File?>(null);
  final idProof = Rx<File?>(null);

  // Error messages
  final errorName = ''.obs;
  final errorMobile = ''.obs;
  final errorEmail = ''.obs;
  final errorOfficer = ''.obs;
  final errorPurpose = ''.obs;
  final errorPhoto = ''.obs;
  final errorId = ''.obs;
  var showQr = false.obs;
  var qrImageUrl = "".obs;
  // Loading state
  final isLoading = false.obs;
  final visitorType = "".obs;
  final errorVisitorType = "".obs;

  final ApiProvider _apiProvider = ApiProvider();
  var photoBase64 = ''.obs;
  var idtoBase64 = ''.obs;
  // Pick image from camera
  Future<void> capturePhoto() async {
    final picker = ImagePicker();
    final picked =
        await picker.pickImage(source: ImageSource.camera, imageQuality: 60);
    if (picked != null) {
      photo.value = File(picked.path);
      final bytes = await File(picked.path).readAsBytes();
      photoBase64.value = base64Encode(bytes); // convert to base64
      debugPrint('photoBase64: ${photoBase64.value}');
      debugPrint('photo.value: ${photo.value}');
      errorPhoto.value = '';
    }
  }

  // Pick ID file
  Future<void> uploadId() async {
    final picker = ImagePicker();
    final picked =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 60);
    if (picked != null) {
      idProof.value = File(picked.path);

      final bytes = await File(picked.path).readAsBytes();
      idtoBase64.value = base64Encode(bytes); // convert to base64
      debugPrint('idtoBase64: ${idtoBase64.value}');
      errorId.value = '';
    }
  }

  final users = <UserModel>[].obs;
  var errorMessage = ''.obs;

  Future<void> fetchAllUsers() async {
    try {
      isLoading(true);
      var data = await ApiProvider.getAllUsers();
      if (data.isNotEmpty) {
        // Filter out admin users
        var filtered = data.where((u) => u.role != 'admin').toList();
        if (filtered.isNotEmpty) {
          users.assignAll(filtered);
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

// // Officer model

  Future<void> submit() async {
    // Reset errors
    errorName.value = '';
    errorMobile.value = '';
    errorEmail.value = '';
    errorOfficer.value = '';
    errorPurpose.value = '';
    errorPhoto.value = '';
    errorId.value = '';
    errorVisitorType.value = '';
    // Validations
    if (nameCtrl.text.trim().isEmpty) errorName.value = "Name required";
    if (mobileCtrl.text.trim().isEmpty) {
      errorMobile.value = "Mobile required";
    } else if (!GetUtils.isNumericOnly(mobileCtrl.text) ||
        mobileCtrl.text.length < 10) {
      errorMobile.value = "Invalid mobile number";
    }
    if (visitorType.value.isEmpty)
      errorVisitorType.value = "Select visitor type";

    if (officerId.value == 0) errorOfficer.value = "Select officer";
    if (purposeCtrl.text.trim().isEmpty)
      errorPurpose.value = "Purpose required";

    // Photo validation
    if (photo.value == null) {
      errorPhoto.value = "Photo is required";
    }

    // ID validation
    if (idProof.value == null) {
      errorId.value = "ID proof is required";
    }

    // If any error exists, stop submission
    if (errorName.isNotEmpty ||
        errorMobile.isNotEmpty ||
        errorVisitorType.isNotEmpty ||
        errorOfficer.isNotEmpty ||
        errorPurpose.isNotEmpty ||
        errorPhoto.isNotEmpty ||
        errorId.isNotEmpty) return;

    try {
      isLoading.value = true;

      // Call API
      final success = await ApiProvider.submitVisitorCheckIn(
        // token: "YOUR_BEARER_TOKEN", // replace with actual token
        name: nameCtrl.text.trim(),
        mobile: mobileCtrl.text.trim(),
        email: emailCtrl.text.trim(),
        organization: companyCtrl.text.trim(),
        officerId: officerId.value,
        purpose: purposeCtrl.text.trim(),
        visitorType: visitorType.value, // 👈 pass visitor type
        photo:
            photo.value, //photoBase64.value, // add photo base64 if available
        idProof:
            idProof.value, // idtoBase64.value, // add ID base64 if available
      );

      isLoading.value = false;

      if (success) {
        // Mock token for display
        final mockToken = DateTime.now().millisecondsSinceEpoch % 10000;
        final qrData = "vms://token/$mockToken";
        Get.back(); // Close check-in screen
        Get.snackbar("Success", "Visitor check-in Successful",
            backgroundColor: Colors.green, colorText: Colors.white);

        // Show dialog
        // Get.dialog(
        //   AlertDialog(
        //     title: const Text("Check-in Successful"),
        //     content: Column(
        //       mainAxisSize: MainAxisSize.min,
        //       children: [
        //         Text("Token: $mockToken", style: const TextStyle(fontSize: 22)),
        //         const SizedBox(height: 8),
        //         Text("Estimated wait time: ${mockToken % 5 + 5} mins"),
        //         const SizedBox(height: 16),
        //         Container(
        //           height: 150,
        //           width: 150,
        //           color: Colors.grey[200],
        //           alignment: Alignment.center,
        //           child: Text("QR\n$qrData",
        //               textAlign: TextAlign.center,
        //               style: const TextStyle(fontSize: 14)),
        //         ),
        //       ],
        //     ),
        //     actions: [
        //       TextButton(
        //           onPressed: () {
        //             Get.back(); // Close dialog
        //             Get.back(); // Close dialog
        //           },
        //           child: const Text("OK")),
        //       // ElevatedButton(
        //       //     onPressed: () {}, child: const Text("Print Token")),

        //       ElevatedButton(
        //         onPressed: () async {
        //           final pdf = pw.Document();

        //           pdf.addPage(
        //             pw.Page(
        //               build: (context) => pw.Center(
        //                 child: pw.Column(
        //                   mainAxisSize: pw.MainAxisSize.min,
        //                   children: [
        //                     pw.Text("Visitor Token",
        //                         style: pw.TextStyle(fontSize: 24)),
        //                     pw.SizedBox(height: 8),
        //                     pw.Text("Token: $mockToken",
        //                         style: pw.TextStyle(fontSize: 22)),
        //                     pw.SizedBox(height: 8),
        //                     pw.Text(
        //                         "Estimated wait time: ${mockToken % 5 + 5} mins"),
        //                     pw.SizedBox(height: 16),
        //                     pw.Container(
        //                       height: 150,
        //                       width: 150,
        //                       // color: PdfColors.grey300,
        //                       alignment: pw.Alignment.center,
        //                       child: pw.Text("QR\n$qrData",
        //                           textAlign: pw.TextAlign.center),
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             ),
        //           );

        //           await Printing.layoutPdf(
        //             onLayout: (format) async => pdf.save(),
        //           );
        //         },
        //         child: const Text("Print Token"),
        //       )
        //     ],
        //   ),
        //   barrierDismissible: false,
        // );
      } else {
        Get.snackbar("Failed", "Visitor check-in failed",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
}

class OfficerModel {
  final int id;
  final String name;
  OfficerModel({required this.id, required this.name});
}
