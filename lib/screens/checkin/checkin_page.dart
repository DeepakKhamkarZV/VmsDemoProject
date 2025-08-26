import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/checkin_controller.dart';

class CheckinPage extends StatelessWidget {
  const CheckinPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CheckinController c = Get.put(CheckinController());

    Widget fieldGap() => const SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: const Text("Visitor Check-in")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    c.showQr.value = !c.showQr.value; // toggle image visibility
                  },
                  icon: const Icon(Icons.qr_code),
                  label: Obx(() =>
                      Text(c.showQr.value ? "Hide QR Code" : "Show QR Code")),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                ),
                const SizedBox(height: 20),

                // Image from API or asset
                Obx(() => c.showQr.value
                    ? Center(
                        child:
                            // c.qrImageUrl.value.isNotEmpty
                            // From API
                            // ?
                            Image.asset(
                        "assets/images/qrcode.png",
                        width: 200,
                        height: 200,
                      ))
                    : const SizedBox.shrink()),
                c.showQr.value ? SizedBox(height: 20) : const SizedBox.shrink(),
                TextField(
                  controller: c.nameCtrl,
                  decoration: InputDecoration(
                    labelText: "Full Name *",
                    hintText: "Enter your full name",
                    border: const OutlineInputBorder(),
                    errorText:
                        c.errorName.value.isEmpty ? null : c.errorName.value,
                  ),
                  onChanged: (_) => c.errorName.value = '',
                ),
                fieldGap(),
                TextField(
                  controller: c.mobileCtrl,
                  decoration: InputDecoration(
                    labelText: "Mobile *",
                    hintText: "Enter your mobile number",
                    border: const OutlineInputBorder(),
                    errorText: c.errorMobile.value.isEmpty
                        ? null
                        : c.errorMobile.value,
                  ),
                  keyboardType: TextInputType.phone,
                  onChanged: (_) => c.errorMobile.value = '',
                ),
                fieldGap(),
                TextField(
                  controller: c.emailCtrl,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter your email",
                    border: const OutlineInputBorder(),
                    errorText:
                        c.errorEmail.value.isEmpty ? null : c.errorEmail.value,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (_) => c.errorEmail.value = '',
                ),
                fieldGap(),
                TextField(
                  controller: c.companyCtrl,
                  decoration: const InputDecoration(
                    labelText: "Organization / Company",
                    hintText: "Enter your company name",
                    border: OutlineInputBorder(),
                  ),
                ),
                fieldGap(),
                Obx(() {
                  if (c.isLoading.value && c.users.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  var availableUsers = c.users
                      .where((u) => u.name.toLowerCase() != 'admin')
                      .toList();

                  return DropdownButtonFormField<int>(
                    isExpanded: true,
                    value: c.officerId.value == 0 ? null : c.officerId.value,
                    items: availableUsers.isNotEmpty
                        ? availableUsers
                            .map((o) => DropdownMenuItem(
                                  value: o.id,
                                  child: Text(o.name),
                                ))
                            .toList()
                        : [
                            const DropdownMenuItem(
                                value: 0, child: Text('No users'))
                          ],
                    onChanged: (val) {
                      c.officerId.value = val ?? 0;
                      c.errorOfficer.value = '';
                    },
                    decoration: InputDecoration(
                      labelText: "Meeting With *",
                      border: const OutlineInputBorder(),
                      errorText: c.errorOfficer.value.isEmpty
                          ? null
                          : c.errorOfficer.value,
                    ),
                  );
                }),
                fieldGap(),
                // Visitor Type Dropdown
                Obx(() {
                  return DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: c.visitorType.value.isEmpty
                        ? null
                        : c.visitorType.value,
                    items: const [
                      DropdownMenuItem(
                          value: "Visitor", child: Text("Visitor")),
                      DropdownMenuItem(value: "VIP", child: Text("VIP")),
                    ],
                    onChanged: (val) {
                      c.visitorType.value = val ?? "";
                      c.errorVisitorType.value = "";
                    },
                    decoration: InputDecoration(
                      labelText: "Visitor Type *",
                      border: const OutlineInputBorder(),
                      errorText: c.errorVisitorType.value.isEmpty
                          ? null
                          : c.errorVisitorType.value,
                    ),
                  );
                }),
                fieldGap(),

                TextField(
                  controller: c.purposeCtrl,
                  decoration: InputDecoration(
                    labelText: "Purpose *",
                    hintText: "Enter purpose of visit",
                    border: const OutlineInputBorder(),
                    errorText: c.errorPurpose.value.isEmpty
                        ? null
                        : c.errorPurpose.value,
                  ),
                ),
                fieldGap(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (c.photo.value != null)
                      Image.file(c.photo.value!,
                          height: 200, fit: BoxFit.cover),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: c.capturePhoto,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text("Capture Photo"),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                    if (c.errorPhoto.value.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          c.errorPhoto.value,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
                fieldGap(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (c.idProof.value != null)
                      Image.file(c.idProof.value!,
                          height: 200, fit: BoxFit.cover),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: c.uploadId,
                      icon: const Icon(Icons.badge),
                      label: const Text("Upload ID"),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                    if (c.errorId.value.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          c.errorId.value,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: c.isLoading.value ? null : c.submit,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 60),
                    textStyle: const TextStyle(fontSize: 20),
                  ),
                  child: c.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Submit"),
                ),
              ],
            )),
      ),
    );
  }
}
