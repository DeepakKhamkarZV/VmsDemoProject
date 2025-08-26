import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/qr_checkin_controller.dart';

class QrCheckinPage extends StatelessWidget {
  final String qrData;
  const QrCheckinPage({super.key, required this.qrData});

  @override
  Widget build(BuildContext context) {
    final QrCheckinController c = Get.put(QrCheckinController(qrData));

    return Scaffold(
      appBar: AppBar(title: const Text("QR Check-in")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("QR Data: $qrData",
                    style: const TextStyle(fontSize: 14, color: Colors.grey)),
                const SizedBox(height: 16),
                _formTile(
                  child: TextField(
                    controller: c.nameCtrl,
                    decoration: const InputDecoration(labelText: "Name"),
                    onChanged: (_) => c.errorName.value = '',
                  ),
                  error: c.errorName.value,
                ),
                const SizedBox(height: 16),
                _formTile(
                  child: TextField(
                    controller: c.mobileCtrl,
                    decoration: const InputDecoration(labelText: "Mobile"),
                    keyboardType: TextInputType.phone,
                    onChanged: (_) => c.errorMobile.value = '',
                  ),
                  error: c.errorMobile.value,
                ),
                const SizedBox(height: 16),
                _formTile(
                  child: DropdownButtonFormField<String>(
                    value: c.category.value.isEmpty ? null : c.category.value,
                    items: c.categories
                        .map((cat) =>
                            DropdownMenuItem(value: cat, child: Text(cat)))
                        .toList(),
                    onChanged: (val) {
                      c.category.value = val ?? '';
                      c.errorCategory.value = '';
                    },
                    decoration: const InputDecoration(labelText: "Category"),
                  ),
                  error: c.errorCategory.value,
                ),
                const SizedBox(height: 16),
                _formTile(
                  child: DropdownButtonFormField<String>(
                    value: c.reason.value.isEmpty ? null : c.reason.value,
                    items: c.reasons
                        .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                        .toList(),
                    onChanged: (val) {
                      c.reason.value = val ?? '';
                      c.errorReason.value = '';
                    },
                    decoration: const InputDecoration(labelText: "Reason"),
                  ),
                  error: c.errorReason.value,
                ),
                const SizedBox(height: 16),
                _formTile(
                  child: Column(
                    children: [
                      if (c.photo.value != null)
                        Image.file(c.photo.value!, height: 150),
                      ElevatedButton(
                        onPressed: c.capturePhoto,
                        child: const Text("Capture Photo"),
                      ),
                    ],
                  ),
                  error: c.errorPhoto.value,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: c.isLoading.value ? null : c.submit,
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50)),
                  child: c.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Submit Check-in"),
                ),
              ],
            )),
      ),
    );
  }

  Widget _formTile({required Widget child, required String error}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            child,
            if (error.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(error, style: const TextStyle(color: Colors.red)),
              ),
          ],
        ),
      ),
    );
  }
}
