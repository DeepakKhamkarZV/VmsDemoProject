import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/widgets/VisitorCard.dart';
import '../../../controllers/officer_controller.dart';
import '../../../widgets/token_display_widget.dart';
import '../../../models/officer_dashboard_model.dart';

class OfficerDashboard extends StatelessWidget {
  const OfficerDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final OfficerController c = Get.put(OfficerController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Officer Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: c.loadDashboard, // refresh API
            tooltip: 'Refresh',
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: c.handleLogout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() {
        if (c.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final dashboard = c.dashboardData.value;
        if (dashboard == null) {
          return const Center(child: Text("No data available"));
        }

        // ✅ Show visitors based on selected tab
        List<VisitorNewModel> visitorsToShow;
        switch (c.selectedTab.value) {
          case "pending":
            visitorsToShow = dashboard.pendingVisitors;
            break;
          case "checkedIn":
            visitorsToShow = dashboard.checkedInVisitors;
            break;
          case "checkedOut":
            visitorsToShow = dashboard.checkedOutVisitors;
            break;
          default:
            visitorsToShow = [];
        }

        return RefreshIndicator(
          onRefresh: c.loadDashboard,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // 🔹 Summary Cards
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildSummaryCard(
                          title: "Pending Approvals",
                          count: dashboard.counts.pending,
                          color: Colors.amber,
                          isSelected: c.selectedTab.value == "pending",
                          onTap: () => c.selectedTab.value = "pending",
                        ),
                        const SizedBox(width: 8),
                        _buildSummaryCard(
                          title: "Checked-in Visitors",
                          count: dashboard.counts.checkedIn,
                          color: Colors.green,
                          isSelected: c.selectedTab.value == "checkedIn",
                          onTap: () => c.selectedTab.value = "checkedIn",
                        ),
                        const SizedBox(width: 8),
                        _buildSummaryCard(
                          title: "Checked-out Visitors",
                          count: dashboard.counts.checkedOut,
                          color: Colors.grey,
                          isSelected: c.selectedTab.value == "checkedOut",
                          onTap: () => c.selectedTab.value = "checkedOut",
                        ),
                      ],
                    ),
                  ),
                ),

                // 🔹 Queue summary
                ExpansionTile(
                  initiallyExpanded: true,
                  title: const Text(
                    'Queue Summary',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  leading: const Icon(Icons.queue, color: Colors.blueAccent),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: SizedBox(
                        height: 360,
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 5,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.blue.shade400,
                                  Colors.blue.shade900
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: TokenDisplayWidget(),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // ✅ Admin Message
                    Obx(() => c.adminMessage.isNotEmpty
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.info_outline,
                                      color: Colors.orange.shade800),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Admin: ${c.adminMessage.value}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : const SizedBox.shrink()),
                  ],
                ),

                // 🔹 Visitors List (changes with selected tab)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: visitorsToShow.isEmpty
                      ? const Center(child: Text("No visitors available"))
                      : ListView.builder(
                          itemCount: visitorsToShow.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            final visitor = visitorsToShow[index];
                            return VisitorCardScreen(
                              visitor: visitor,
                              onApprove: () {
                                c.updateStatus(visitor.id, "approved");
                              },
                              onReject: () {
                                c.updateStatus(visitor.id, "rejected");
                              },
                              onCheckout: () {
                                c.checkoutVisitor(
                                  visitor.id,
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  // 🔹 Helper widget for summary card
  Widget _buildSummaryCard({
    required String title,
    required int count,
    required Color color,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 160,
        child: Card(
          color: isSelected ? color.withOpacity(0.9) : color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: isSelected ? 6 : 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "$count",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
