import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool?> showConfirmModal({
  required BuildContext context,
  required String titleKey,
  required String messageKey,
  String confirmKey = "confirm",
  String cancelKey = "cancel",
}) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(titleKey.tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(messageKey.tr),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelKey.tr),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              backgroundColor: Colors.red,
            ),
            child: Text(confirmKey.tr),
          ),
        ],
      );
    },
  );
}
