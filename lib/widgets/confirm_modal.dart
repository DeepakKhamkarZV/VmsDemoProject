import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../res/colors.dart';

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
        title: Text(
          titleKey.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        content: Text(
          messageKey.tr,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              cancelKey.tr,
              style: TextStyle(color: AppColors.subtext),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              backgroundColor: AppColors.danger,
              foregroundColor: AppColors.white,
            ),
            child: Text(confirmKey.tr),
          ),
        ],
      );
    },
  );
}
