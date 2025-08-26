import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/visitor_logs_controller.dart';
import '../../models/visit_log_model.dart';

class VisitorLogsPage extends StatelessWidget {
  final VisitorLogsController c = Get.put(VisitorLogsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Visitor Logs")),
      body: Column(
        children: [
          _buildFilters(context),
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                itemCount: c.filteredLogs.length,
                itemBuilder: (_, i) {
                  final log = c.filteredLogs[i];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(log.photoUrl),
                    ),
                    title: Text("${log.name} (${log.token})"),
                    subtitle: Text(
                        "Officer: ${log.officer}\nCheck-in: ${log.checkInTime}\nCheckout: ${log.checkoutTime ?? '-'}\nDuration: ${log.meetingDuration.inMinutes} mins"),
                    trailing: PopupMenuButton<String>(
                      onSelected: (val) {
                        if (val == 'notes') {
                          _showNotesDialog(context, log);
                        } else if (val == 'checkout') {
                          c.checkoutVisitor(log.id);
                        } else if (val == 'sms') {
                          c.resendSms(log.id);
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(value: 'notes', child: Text("Add Notes")),
                        PopupMenuItem(
                            value: 'checkout', child: Text("Checkout")),
                        PopupMenuItem(value: 'sms', child: Text("Re-send SMS")),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
          _buildPagination()
        ],
      ),
    );
  }

  Widget _buildFilters(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          ElevatedButton(
            onPressed: () async {
              final picked = await showDateRangePicker(
                context: context,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                c.dateRange = picked;
                c.applyFilters();
              }
            },
            child: Text("Pick Date Range"),
          ),
          DropdownButton<String>(
            hint: Text("Status"),
            value: c.statusFilter,
            items: ["inProgress", "completed"]
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (val) {
              c.statusFilter = val;
              c.applyFilters();
            },
          ),
          IconButton(
            icon: Icon(Icons.sort),
            onPressed: () {
              c.sortAsc.value = !c.sortAsc.value;
              c.applyFilters();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPagination() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: c.currentPage.value > 1 ? c.prevPage : null,
            ),
            Text("Page ${c.currentPage.value}"),
            IconButton(
              icon: Icon(Icons.arrow_forward),
              onPressed:
                  c.filteredLogs.length == c.pageSize ? c.nextPage : null,
            ),
          ],
        ));
  }

  void _showNotesDialog(BuildContext context, VisitLogModel log) {
    final ctrl = TextEditingController(text: log.notes);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Notes"),
        content: TextField(controller: ctrl),
        actions: [
          TextButton(
            onPressed: () {
              c.addNotes(log.id, ctrl.text);
              Navigator.pop(context);
            },
            child: Text("Save"),
          )
        ],
      ),
    );
  }
}
