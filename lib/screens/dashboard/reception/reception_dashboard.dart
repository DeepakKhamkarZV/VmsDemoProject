import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/reception_controller.dart';

class ReceptionDashboard extends StatelessWidget {
  final ReceptionController c = Get.put(ReceptionController());
  final delayCtrl = TextEditingController();
  final msgCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reception Dashboard"),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () async {
              await c.loadDashboard();
            },
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              c.handleLogout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: () async {
            await c.loadDashboard();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Officer Dropdown
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Obx(() {
                      if (c.isLoading.value && c.users.isEmpty) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      var availableUsers = c.users
                          .where((u) => u.name.toLowerCase() != 'admin')
                          .toList();

                      return DropdownButtonFormField<int>(
                        isExpanded: true,
                        value:
                            c.officerId.value == 0 ? null : c.officerId.value,
                        items: availableUsers.isNotEmpty
                            ? availableUsers
                                .map((o) => DropdownMenuItem(
                                      value: o.id,
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 14,
                                            backgroundColor:
                                                Colors.blue.shade100,
                                            child: Text(
                                              o.name.isNotEmpty
                                                  ? o.name[0].toUpperCase()
                                                  : "?",
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Text(o.name,
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500)),
                                        ],
                                      ),
                                    ))
                                .toList()
                            : [
                                const DropdownMenuItem(
                                    value: 0, child: Text('No officers found'))
                              ],
                        onChanged: (val) {
                          c.onOfficerChanged(val!);
                        },
                        decoration: InputDecoration(
                          labelText: "Select Officer",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 14, horizontal: 12),
                          prefixIcon: const Icon(Icons.person_outline),
                          errorText: c.errorOfficer.value.isEmpty
                              ? null
                              : c.errorOfficer.value,
                        ),
                      );
                    }),
                  ),
                ),

                // Token Counts Summary
                Obx(() {
                  if (c.dashboardData.value == null) {
                    return const SizedBox.shrink();
                  }

                  final counts = c.dashboardData.value!.counts;
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Token Summary",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _buildCountCard(
                                  "Pending",
                                  counts.pending.toString(),
                                  Colors.orange,
                                  Icons.schedule,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildCountCard(
                                  "Checked In",
                                  counts.checkedIn.toString(),
                                  Colors.green,
                                  Icons.check_circle,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildCountCard(
                                  "Checked Out",
                                  counts.checkedOut.toString(),
                                  Colors.grey,
                                  Icons.logout,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                // Current Token Display
                Obx(() {
                  if (c.dashboardData.value == null) {
                    return const SizedBox.shrink();
                  }

                  // Find current officer's token data
                  final currentOfficer = c
                      .dashboardData.value!.data.officerTokens
                      .where(
                          (officer) => officer.officerId == c.officerId.value)
                      .firstOrNull;

                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.indigo.shade600, Colors.blue.shade400],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Current Token",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          currentOfficer?.currentToken?.toString() ?? 'N/A',
                          style: const TextStyle(
                            color: Colors.yellowAccent,
                            fontSize: 80,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Next Token",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          currentOfficer?.nextToken?.toString() ?? 'N/A',
                          style: const TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Officer: ${currentOfficer?.officerName ?? 'Unknown'}",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 16),

                // Admin Message
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      c.adminMessage.value,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                const Divider(),

                // Delay / Reschedule Tool
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        TextField(
                          controller: delayCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                              labelText: "Delay Minutes",
                              border: OutlineInputBorder()),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: msgCtrl,
                          decoration: const InputDecoration(
                              labelText: "Custom Message",
                              border: OutlineInputBorder()),
                        ),
                        const SizedBox(height: 12),
                        // ElevatedButton.icon(
                        //   onPressed: () {
                        //     final delay = int.tryParse(delayCtrl.text) ?? 0;
                        //     c.triggerQueueDelay(
                        //       criteria: "all",
                        //       delayMinutes: delay,
                        //       message: msgCtrl.text,
                        //     );
                        //   },
                        //   icon: const Icon(Icons.schedule),
                        //   label: const Text("Apply Queue Delay"),
                        //   style: ElevatedButton.styleFrom(
                        //     minimumSize: const Size.fromHeight(45),
                        //   ),
                        // ),
                        ElevatedButton.icon(
                          onPressed: () async {
                            final delay = int.tryParse(delayCtrl.text) ?? 0;

                            // Call API; message can be optional (auto-composed in controller)
                            await c.triggerQueueDelay(
                              criteria: "all",
                              delayMinutes: delay,
                              message: msgCtrl.text,
                            );

                            // Clear inputs and dismiss keyboard
                            delayCtrl.clear();
                            msgCtrl.clear();
                            FocusScope.of(context).unfocus();
                          },
                          icon: const Icon(Icons.schedule),
                          label: const Text("Apply Queue Delay"),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(45),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            heroTag: "checkin_button",
            onPressed: () => c.checkInVisitor(),
            label: const Text("Check In"),
            icon: const Icon(Icons.login),
          ),
          const SizedBox(height: 16),
          FloatingActionButton.extended(
            heroTag: "visitors_button",
            onPressed: () => c.gotoVisitor(),
            label: const Text("View Visitors"),
            icon: const Icon(Icons.people_alt_outlined),
          ),
        ],
      ),
    );
  }

  Widget _buildCountCard(
      String title, String count, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            count,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color.withOpacity(0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
