import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/controllers/checkin_controller.dart';
import 'package:vms_new/widgets/custom_button.dart';
import 'package:vms_new/widgets/custom_text_field.dart';
import '../../res/styles.dart';

class VisitorCheckInPage extends StatelessWidget {
  VisitorCheckInPage({super.key});
  @override
  Widget build(BuildContext context) {
    final CheckinController c = Get.put(CheckinController());

    final nameCtrl = TextEditingController();
    final mobileCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final companyCtrl = TextEditingController();
    final purposeCtrl = TextEditingController();

    // TODO: integrate camera / file picker for photo & ID
    String? base64Photo;
    String? base64Id;

    Widget fieldGap() => const SizedBox(height: 12);

    return Scaffold(
      appBar: AppBar(title: const Text('Self Check-In')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                Text('Welcome! Please enter your details', style: AppText.h2),
                fieldGap(),
                CustomTextField(
                  label: 'Full Name *',
                  controller: nameCtrl,
                  hintKey: 'Enter your full name',
                  keyboardType: TextInputType.text,
                ),
                fieldGap(),
                CustomTextField(
                  label: 'Mobile *',
                  controller: mobileCtrl,
                  hintKey: 'Enter your mobile number',
                  keyboardType: TextInputType.phone,
                ),
                fieldGap(),
                CustomTextField(
                  label: 'Email',
                  controller: emailCtrl,
                  hintKey: 'Enter your email address',
                  keyboardType: TextInputType.emailAddress,
                ),
                fieldGap(),
                CustomTextField(
                  label: 'Company',
                  controller: companyCtrl,
                  hintKey: 'Enter your company name',
                  keyboardType: TextInputType.text,
                ),
                fieldGap(),
                CustomTextField(
                  label: 'Purpose *',
                  controller: purposeCtrl,
                  hintKey: 'Enter purpose of visit',
                  keyboardType: TextInputType.text,
                ),
                fieldGap(),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          // TODO: pick/capture photo -> base64Photo
                          Get.snackbar('Photo', 'Demo photo attached (mock)');
                          base64Photo = base64Encode(utf8.encode('demo-photo'));
                        },
                        icon: const Icon(Icons.camera_alt_outlined),
                        label: const Text('Capture Photo *'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          // TODO: pick ID file -> base64Id
                          Get.snackbar('ID', 'Demo ID attached (mock)');
                          base64Id = base64Encode(utf8.encode('demo-id'));
                        },
                        icon: const Icon(Icons.badge_outlined),
                        label: const Text('Upload ID *'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Obx(() => CustomButton(
                //       textKey: c.submitting.value ? 'Submitting...' : 'Submit',
                //       isLoading: c.submitting.value,
                //       onPressed: () async {
                //         c.name.value = nameCtrl.text;
                //         c.mobile.value = mobileCtrl.text;
                //         c.email.value = emailCtrl.text;
                //         c.company.value = companyCtrl.text;
                //         c.purpose.value = purposeCtrl.text;

                //         final ok = await c.submitCheckIn(
                //             base64Photo: base64Photo, base64Id: base64Id);
                //         if (ok) {
                //           Get.defaultDialog(
                //             title: 'Awaiting Approval',
                //             middleText:
                //                 'Your request has been submitted. Please wait for approval.',
                //             textConfirm: 'OK',
                //             onConfirm: Get.back,
                //           );
                //         }
                //       },
                //     )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
