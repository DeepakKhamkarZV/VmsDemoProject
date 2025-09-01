import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/report_controller.dart';
import '../../widgets/custom_text_field.dart';
import '../../res/styles.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  Future<String?> _pickDate(BuildContext context, {DateTime? init}) async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: init ?? now,
      firstDate: DateTime(now.year - 3),
      lastDate: DateTime(now.year + 3),
    );
    return d?.toIso8601String();
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ReportController());

    final fromCtrl = TextEditingController();
    final toCtrl = TextEditingController();
    int? selectedOfficerId; // Changed to int
    final deptCtrl = TextEditingController();
    final orgCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Filters Header
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Filters', style: AppText.h2),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final v = await _pickDate(context);
                      if (v != null) fromCtrl.text = v;
                    },
                    child: AbsorbPointer(
                        child: CustomTextField(
                      label: 'From Date',
                      controller: fromCtrl,
                      hintKey: 'From Date',
                    )),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final v = await _pickDate(context);
                      if (v != null) toCtrl.text = v;
                    },
                    child: AbsorbPointer(
                        child: CustomTextField(
                      label: 'To Date',
                      controller: toCtrl,
                      hintKey: 'To Date',
                    )),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    width: 200,
                    child: Obx(() {
                      if (c.officers.isEmpty) {
                        return const Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Text('Loading...'),
                        );
                      }

                      return DropdownButtonFormField<int>(
                        value: selectedOfficerId,
                        isDense: true,
                        items: c.officers.map((officer) {
                          return DropdownMenuItem<int>(
                            value: officer.id,
                            child: Text(officer.name),
                          );
                        }).toList(),
                        onChanged: (value) {
                          selectedOfficerId = value;
                          debugPrint('selectedOfficerId: $selectedOfficerId');
                        },
                        decoration: InputDecoration(
                          hintText: 'Select Officer',
                          // isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical:
                                0, // 👈 important: no extra height for hint
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(color: Colors.black),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(color: Colors.black),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide:
                                const BorderSide(color: Colors.black, width: 1),
                          ),
                        ),
                        hint: const Text(
                          // 👈 use `hint` here instead of `hintText`
                          'Select Officer',
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 150,
                    child: CustomTextField(
                      label: 'Department',
                      controller: deptCtrl,
                      hintKey: 'Department',
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 150,
                    child: CustomTextField(
                      label: 'Organization',
                      controller: orgCtrl,
                      hintKey: 'Organization',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                // IconButton(
                //   onPressed: () => c.fetchOfficers(),
                //   icon: const Icon(Icons.refresh),
                //   tooltip: 'Refresh Officers',
                // ),
                // const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    c.setFilter(ReportFilter(
                      fromDate: fromCtrl.text.trim().isEmpty
                          ? null
                          : fromCtrl.text.trim(),
                      toDate: toCtrl.text.trim().isEmpty
                          ? null
                          : toCtrl.text.trim(),
                      officerName: selectedOfficerId.toString(),
                      department: deptCtrl.text.trim().isEmpty
                          ? null
                          : deptCtrl.text.trim(),
                      organization: orgCtrl.text.trim().isEmpty
                          ? null
                          : orgCtrl.text.trim(),
                    ));
                    c.getReports();
                  },
                  icon: const Icon(Icons.search),
                  label: const Text('Apply'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    // Clear all filters
                    fromCtrl.clear();
                    toCtrl.clear();
                    selectedOfficerId = null;
                    deptCtrl.clear();
                    orgCtrl.clear();
                    c.setFilter(ReportFilter());
                    c.getReports();
                  },
                  icon: const Icon(Icons.clear),
                  label: const Text('Clear'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () async {
                    // Show loading indicator
                    // Get.dialog(
                    //   const Center(
                    //     child: CircularProgressIndicator(),
                    //   ),
                    //   barrierDismissible: false,
                    // );

                    final filePath = await c.downloadReportsCsv();

                    // Close loading dialog
                    // Get.back();

                    if (filePath != null) {
                      Get.snackbar(
                        'Export Complete',
                        'Reports downloaded successfully!',
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                      );
                    }
                  },
                  icon: const Icon(
                    Icons.download,
                    color: Colors.white,
                  ),
                  label: const Text(
                    'Export CSV',
                    style: TextStyle(color: Colors.white),
                  ),
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                if (c.loading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (c.rows.isEmpty) {
                  return const Center(child: Text('No data'));
                }

                return ListView.separated(
                  itemCount: c.rows.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) {
                    final r = c.rows[i];
                    return _InteractiveReportCard(index: i, report: r);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _InteractiveReportCard extends StatefulWidget {
  final int index;
  final dynamic report;

  const _InteractiveReportCard({required this.index, required this.report});

  @override
  State<_InteractiveReportCard> createState() => _InteractiveReportCardState();
}

class _InteractiveReportCardState extends State<_InteractiveReportCard> {
  bool isExpanded = false;

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.report;

    return InkWell(
      onTap: () => setState(() => isExpanded = !isExpanded),
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.grey.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    "${widget.index + 1}. ${r.name}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor(r.status).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    r.status,
                    style: TextStyle(
                      color: _statusColor(r.status),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 28,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text("Mobile: ${r.mobile}"),
            if (isExpanded) ...[
              const SizedBox(height: 8),
              Text("Email: ${r.email}"),
              Text("Organization: ${r.organization}"),
              Text("Purpose: ${r.purpose}"),
              Text("Officer: ${r.officerName}"),
              Text("Check In: ${r.checkInTime}"),
              Text("Check Out: ${r.checkOutTime ?? '—'}"),
              Text("Duration: ${r.duration}"),
            ]
          ],
        ),
      ),
    );
  }
}
