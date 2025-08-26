import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/controllers/reception_controller.dart';
import 'package:vms_new/widgets/VisitorCard.dart';
import '../../../controllers/officer_controller.dart';
import '../../../widgets/token_display_widget.dart';
import '../../../models/reception_visitors_model.dart' as reception;
import '../../../widgets/visitors_view.dart';

class VisitorDashboard extends StatelessWidget {
  const VisitorDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ReceptionController c = Get.put(ReceptionController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Visitor Dashboard'),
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
        List<reception.VisitorModel> visitorsToShow;
        switch (c.selectedTab.value) {
          case "pending":
            visitorsToShow = dashboard.data.pending;
            break;
          case "checkedIn":
            visitorsToShow = dashboard.data.checkedIn;
            break;
          case "checkedOut":
            visitorsToShow = dashboard.data.checkedOut;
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
                            return VisitorViewScreen(
                              visitor: visitor,
                              onApprove: () {
                                // c.updateStatus(visitor.id, "approved");
                              },
                              onReject: () {
                                // c.updateStatus(visitor.id, "rejected");
                              },
                              onCheckout: () {
                                // c.checkoutVisitor(
                                //   visitor.id,
                                // );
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
