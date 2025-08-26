class DashboardSummary {
  final int total;
  final int pending;
  final int approved;
  final int checkedOut;

  DashboardSummary({
    required this.total,
    required this.pending,
    required this.approved,
    required this.checkedOut,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      total: json['total'] ?? 0,
      pending: json['pending'] ?? 0,
      approved: json['approved'] ?? 0,
      checkedOut: json['checked_out'] ?? 0,
    );
  }
}

class DashboardSummaryResponse {
  final bool status;
  final String message;
  final DashboardSummary? data;

  DashboardSummaryResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory DashboardSummaryResponse.fromJson(Map<String, dynamic> json) {
    return DashboardSummaryResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data:
          json['data'] != null ? DashboardSummary.fromJson(json['data']) : null,
    );
  }
}
