import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/controllers/user_log_controller.dart';
import 'package:vms_new/models/user_log_model.dart';
import 'package:vms_new/res/colors.dart';

class UserLogPage extends StatelessWidget {
  const UserLogPage({super.key});

  String formatTime(DateTime? time) {
    if (time == null) return "Active";
    return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserLogController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Log Management"),
        backgroundColor: AppColors.primary,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.userLogs.isEmpty) {
          return const Center(child: Text("No user logs available"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.userLogs.length,
          itemBuilder: (context, index) {
            UserLogModel log = controller.userLogs[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.accent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(log.profileImage),
                ),
                title: Text(
                  log.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      log.role,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Login: ${formatTime(log.loginTime)}",
                      style: const TextStyle(color: Colors.white),
                    ),
                    Text(
                      "Logout: ${formatTime(log.logoutTime)}",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
