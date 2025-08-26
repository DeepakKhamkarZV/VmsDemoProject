import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/controllers/admin_controller.dart';
import 'package:vms_new/res/colors.dart';
import 'package:vms_new/routes/app_pages.dart';
import 'package:vms_new/services/api_endpoints.dart';

import '../../../models/visitor_model.dart';

class AdminDashboard extends StatelessWidget {
  final AdminDashboardController c = Get.put(AdminDashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            tooltip: 'Reports',
            onPressed: () => Get.toNamed(Routes.REPORTS),
            icon: const Icon(Icons.insert_chart_outlined),
          ),
          IconButton(
            tooltip: 'Users',
            onPressed: () => Get.toNamed(Routes.USERS),
            icon: const Icon(Icons.group_outlined),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Get.toNamed(Routes.SETTINGS),
            icon: const Icon(Icons.settings_outlined),
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: () => c.handleLogout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() {
        if (c.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return RefreshIndicator(
          onRefresh: () async => await c.fetchTodaysVisitors(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // if (currentUser.role == "Admin") // only admin sees it
                // ElevatedButton.icon(
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: AppColors.primary,
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 20, vertical: 14),
                //   ),
                //   icon: const Icon(Icons.list_alt, color: Colors.white),
                //   label: const Text(
                //     "User Log Management",
                //     style: TextStyle(color: Colors.white),
                //   ),
                //   onPressed: () {
                //     Get.toNamed(Routes.USER_LOGS);
                //   },
                // ),

                // 🔹 Dashboard Stats
                Obx(() {
                  if (c.isDashboardLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (c.dashboardError.value.isNotEmpty) {
                    return Center(
                      child: Text(
                        c.dashboardError.value,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  if (c.dashboardSummary.value == null) {
                    return const Center(child: Text("No summary available"));
                  }

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildStatCard(
                          "Total",
                          c.dashboardSummary.value!.total,
                          Colors.deepOrange,
                        ),
                        _buildStatCard(
                          "Pending",
                          c.dashboardSummary.value!.pending,
                          Colors.amber,
                        ),
                        _buildStatCard(
                          "Approved",
                          c.dashboardSummary.value!.approved,
                          Colors.lightBlue,
                        ),
                        _buildStatCard(
                          "Checked-Out",
                          c.dashboardSummary.value!.checkedOut,
                          Colors.lightGreen,
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 24),

                // 🔹 Pending Approvals
                Text(
                  "Pending Approvals",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.grey.shade800),
                ),
                const SizedBox(height: 12),
                Obx(() {
                  if (c.pendingVisitors.isEmpty) {
                    return const Text("No pending approvals");
                  }
                  return Column(
                      children: c.pendingVisitors
                          .map((v) => _visitorCard(v))
                          .toList());
                }),
                const SizedBox(height: 24),

                // 🔹 Today's Visitors
                Text(
                  "Today's Visitors",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.grey.shade800),
                ),
                const SizedBox(height: 12),
                Obx(() {
                  if (c.visitors.isEmpty) {
                    return const Text("No visitors for today");
                  }
                  return Column(
                    children: c.visitors
                        .map((v) => _visitorCard(v, showActions: false))
                        .toList(),
                  );
                }),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildStatCard(String title, int count, Color color) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(right: 12),
      elevation: 4,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.2), color.withOpacity(0.4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                count.toString(),
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: color.darken()),
              ),
              const SizedBox(height: 4),
              Text(title,
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500, color: color))
            ],
          ),
        ),
      ),
    );
  }

  Widget _visitorCard(VisitorModel visitor, {bool showActions = true}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: Colors.grey.shade200,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: CachedNetworkImage(
              imageUrl:
                  visitor.photoPath != null && visitor.photoPath!.isNotEmpty
                      ? '${ApiEndpoints.imageBaseUrl}/${visitor.photoPath}'
                      : "",
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              placeholder: (context, url) => Image.asset(
                  "assets/images/default_user.png",
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover),
              errorWidget: (context, url, error) => Image.asset(
                  "assets/images/default_user.png",
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover),
            ),
          ),
        ),
        title: Text(visitor.name,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${visitor.category} • ${visitor.reason}"),
      ),
    );
  }
}

// Extension to darken colors for better stat card text visibility
extension ColorUtils on Color {
  Color darken([double amount = .3]) {
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}
