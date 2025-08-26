class Report {
  final int id;
  final String name;
  final String mobile;
  final String email;
  final String organization;
  final String purpose;
  final String status;
  final String checkInTime;
  final String? checkOutTime;
  final String officerName;

  Report({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.organization,
    required this.purpose,
    required this.status,
    required this.checkInTime,
    this.checkOutTime,
    required this.officerName,
  });

  factory Report.fromJson(Map<String, dynamic> json) {
    return Report(
      id: json['id'],
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      email: json['email'] ?? '',
      organization: json['organization'] ?? '',
      purpose: json['purpose'] ?? '',
      status: json['status'] ?? '',
      checkInTime: json['check_in_time'] ?? '',
      checkOutTime: json['check_out_time'],
      officerName: json['officer']?['name'] ?? '',
    );
  }

  String get duration {
    if (checkOutTime == null) return "—";
    try {
      final inTime = DateTime.parse(checkInTime);
      final outTime = DateTime.parse(checkOutTime!);
      final diff = outTime.difference(inTime);
      return "${diff.inHours}h ${diff.inMinutes % 60}m";
    } catch (_) {
      return "—";
    }
  }
}
