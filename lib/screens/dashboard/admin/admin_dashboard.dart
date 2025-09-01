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
      child: InkWell(
        onTap: () => _showVisitorDetails(Get.context!, visitor),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Header with photo and basic info
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey.shade200,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: CachedNetworkImage(
                      imageUrl: visitor.photoPath != null &&
                              visitor.photoPath!.isNotEmpty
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
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visitor.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Mobile: ${visitor.mobile}",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Visitor details
            Row(
              children: [
                Expanded(
                  child: _buildDetailChip("Status", visitor.category),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildDetailChip("Purpose", visitor.reason),
                ),
              ],
            ),

            // Officer information - compact display
            // if (visitor.meetingWith != null && visitor.meetingWith! > 0) ...[
            //   const SizedBox(height: 8),
            //   Row(
            //     children: [
            //       Icon(
            //         Icons.person_outline,
            //         size: 16,
            //         color: Colors.grey[600],
            //       ),
            //       const SizedBox(width: 6),
            //       Text(
            //         "Officer: ",
            //         style: TextStyle(
            //           fontSize: 12,
            //           color: Colors.grey[600],
            //           fontWeight: FontWeight.w500,
            //         ),
            //       ),
            //       Text(
            //         c.getOfficerName(visitor.meetingWith!),
            //         style: TextStyle(
            //           fontSize: 12,
            //           color: Colors.blue[700],
            //           fontWeight: FontWeight.w600,
            //         ),
            //       ),
            //     ],
            //   ),
            // ],

            // Officer information - prominently displayed
            if (visitor.meetingWith != null && visitor.meetingWith! > 0) ...[
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      color: Colors.blue.shade700,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Meeting with Officer",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            c.getOfficerName(visitor.meetingWith!),
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.blue.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ]),
        ),
      ),
    );
  }

  Widget _buildDetailChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Enhanced visitor details view
  void _showVisitorDetails(BuildContext context, VisitorModel visitor) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey.shade200,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CachedNetworkImage(
                    imageUrl: visitor.photoPath != null &&
                            visitor.photoPath!.isNotEmpty
                        ? '${ApiEndpoints.imageBaseUrl}/${visitor.photoPath}'
                        : "",
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Image.asset(
                        "assets/images/default_user.png",
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover),
                    errorWidget: (context, url, error) => Image.asset(
                        "assets/images/default_user.png",
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  visitor.name,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailRow("Mobile", visitor.mobile),
                _buildDetailRow("Status", visitor.category),
                _buildDetailRow("Purpose", visitor.reason),
                if (visitor.meetingWith != null && visitor.meetingWith! > 0)
                  _buildDetailRow(
                      "Meeting Officer", c.getOfficerName(visitor.meetingWith!),
                      isHighlighted: true),
                _buildDetailRow("Token", "#${visitor.token}"),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value,
      {bool isHighlighted = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              "$label:",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
                color: isHighlighted ? Colors.blue[700] : Colors.black87,
              ),
            ),
          ),
        ],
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
