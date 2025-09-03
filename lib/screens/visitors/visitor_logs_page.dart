import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/visitor_logs_controller.dart';
import '../../models/visit_log_model.dart';
import '../../res/colors.dart';
import '../../filter_screen.dart';

class VisitorLogsPage extends StatelessWidget {
  const VisitorLogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<VisitorLogsController>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(
          'Visitor Logs',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Icons.filter_alt,
              color: AppColors.primary,
            ),
            onPressed: () => Get.to(() => const FilterScreen()),
          ),
        ],
      ),
      body: Column(
        children: [
          // Modern Filter Bar
          _buildModernFilterBar(c),

          // Results Summary
          _buildResultsSummary(c),

          // Visitor Logs List
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                );
              }

              if (c.filteredLogs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 64,
                        color: AppColors.subtext,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No visitor logs found',
                        style: TextStyle(
                          color: AppColors.subtext,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Try adjusting your filters or search criteria',
                        style: TextStyle(
                          color: AppColors.textLight,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: c.filteredLogs.length,
                itemBuilder: (context, i) {
                  final log = c.filteredLogs[i];
                  return _buildVisitorLogCard(log, c);
                },
              );
            }),
          ),

          // Pagination
          _buildPagination(c),
        ],
      ),
    );
  }

  Widget _buildModernFilterBar(VisitorLogsController controller) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.tune,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Active Filters',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => Get.to(() => const FilterScreen()),
                icon: Icon(
                  Icons.edit,
                  size: 16,
                  color: AppColors.primary,
                ),
                label: Text(
                  'Edit',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Obx(() => _buildActiveFilters(controller)),
        ],
      ),
    );
  }

  Widget _buildActiveFilters(VisitorLogsController controller) {
    final hasFilters = controller.dateRange != null ||
        controller.officerFilter != null ||
        controller.statusFilter != null;

    if (!hasFilters) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.bgSecondary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              Icons.info_outline,
              color: AppColors.subtext,
              size: 16,
            ),
            const SizedBox(width: 8),
            Text(
              'No active filters. All visitor logs are shown.',
              style: TextStyle(
                color: AppColors.subtext,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (controller.dateRange != null)
          _buildFilterChip(
            label: 'Date: ${_formatDateRange(controller.dateRange!)}',
            onRemove: () => controller.setDateRange(null),
            color: AppColors.primary,
          ),
        if (controller.officerFilter != null)
          _buildFilterChip(
            label: 'Officer: ${_getOfficerName(controller)}',
            onRemove: () => controller.setOfficerFilter(null),
            color: AppColors.accent,
          ),
        if (controller.statusFilter != null)
          _buildFilterChip(
            label: 'Status: ${controller.statusFilter}',
            onRemove: () => controller.setStatusFilter(null),
            color: _getStatusColor(controller.statusFilter!),
          ),
      ],
    );
  }

  Widget _buildFilterChip({
    required String label,
    required VoidCallback onRemove,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: onRemove,
            borderRadius: BorderRadius.circular(8),
            child: Icon(
              Icons.close,
              size: 14,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsSummary(VisitorLogsController controller) {
    return Obx(() => Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.cardSecondary,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Row(
            children: [
              Icon(
                Icons.analytics,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                'Showing ${controller.filteredLogs.length} of ${controller.logs.length} results',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              if (controller.dateRange != null ||
                  controller.officerFilter != null ||
                  controller.statusFilter != null)
                TextButton(
                  onPressed: controller.clearFilters,
                  child: Text(
                    'Clear All',
                    style: TextStyle(
                      color: AppColors.danger,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
        ));
  }

  Widget _buildVisitorLogCard(
      VisitLogModel log, VisitorLogsController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: _getStatusColor(log.status).withOpacity(0.1),
          child: Icon(
            _getStatusIcon(log.status),
            color: _getStatusColor(log.status),
            size: 20,
          ),
        ),
        title: Text(
          "", // log.visitorName,"",
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              'Officer: ${log.officer}',
              style: TextStyle(
                color: AppColors.subtext,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Check-in: ${_formatDateTime(log.checkInTime)}',
              style: TextStyle(
                color: AppColors.textLight,
                fontSize: 12,
              ),
            ),
            if (log.checkoutTime != null) ...[
              const SizedBox(height: 2),
              Text(
                'Check-out: ${_formatDateTime(log.checkoutTime!)}',
                style: TextStyle(
                  color: AppColors.textLight,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: Icon(
            Icons.more_vert,
            color: AppColors.subtext,
          ),
          onSelected: (value) => _handleMenuAction(value, log, controller),
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'notes',
              child: Row(
                children: [
                  Icon(Icons.note_add, color: AppColors.primary, size: 18),
                  const SizedBox(width: 8),
                  const Text("Add Notes"),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'checkout',
              child: Row(
                children: [
                  Icon(Icons.logout, color: AppColors.success, size: 18),
                  const SizedBox(width: 8),
                  const Text("Checkout"),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'sms',
              child: Row(
                children: [
                  Icon(Icons.sms, color: AppColors.info, size: 18),
                  const SizedBox(width: 8),
                  const Text("Re-send SMS"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPagination(VisitorLogsController controller) {
    return Obx(() => Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border(
              top: BorderSide(color: AppColors.borderLight),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: controller.currentPage.value > 1
                      ? AppColors.primary
                      : AppColors.textLight,
                ),
                onPressed: controller.currentPage.value > 1
                    ? controller.prevPage
                    : null,
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Page ${controller.currentPage.value}",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.arrow_forward_ios,
                  color: controller.filteredLogs.length == controller.pageSize
                      ? AppColors.primary
                      : AppColors.textLight,
                ),
                onPressed: controller.filteredLogs.length == controller.pageSize
                    ? controller.nextPage
                    : null,
              ),
            ],
          ),
        ));
  }

  void _handleMenuAction(
      String action, VisitLogModel log, VisitorLogsController controller) {
    switch (action) {
      case 'notes':
        _showNotesDialog(Get.context!, log, controller);
        break;
      case 'checkout':
        controller.checkoutVisitor(log.id);
        break;
      case 'sms':
        controller.resendSms(log.id);
        break;
    }
  }

  void _showNotesDialog(BuildContext context, VisitLogModel log,
      VisitorLogsController controller) {
    final ctrl = TextEditingController(text: log.notes);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          "Add Notes",
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: TextField(
          controller: ctrl,
          decoration: InputDecoration(
            hintText: 'Enter notes...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TextStyle(color: AppColors.subtext),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              controller.addNotes(log.id, ctrl.text);
              Navigator.pop(context);
              Get.snackbar(
                'Success',
                'Notes added successfully',
                backgroundColor: AppColors.success,
                colorText: AppColors.white,
                snackPosition: SnackPosition.TOP,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  String _formatDateRange(DateTimeRange range) {
    return '${_formatDate(range.start)} - ${_formatDate(range.end)}';
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String _getOfficerName(VisitorLogsController controller) {
    if (controller.officerFilter == null) return '';
    final officer = controller.officers
        .firstWhereOrNull((o) => o.id.toString() == controller.officerFilter);
    return officer?.name ?? 'Unknown';
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'inprogress':
        return AppColors.inProgressColor;
      case 'completed':
        return AppColors.completedColor;
      default:
        return AppColors.pendingColor;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'inprogress':
        return Icons.schedule;
      case 'completed':
        return Icons.check_circle;
      default:
        return Icons.pending;
    }
  }
}
