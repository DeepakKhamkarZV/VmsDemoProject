class VisitLogModel {
  final String id;
  final String photoUrl;
  final String name;
  final String mobile;
  final String officer;
  final String reason;
  final String token;
  final DateTime checkInTime;
  final DateTime? checkoutTime;
  final String status; // "inProgress", "completed"
  final String notes;

  VisitLogModel({
    required this.id,
    required this.photoUrl,
    required this.name,
    required this.mobile,
    required this.officer,
    required this.reason,
    required this.token,
    required this.checkInTime,
    this.checkoutTime,
    required this.status,
    this.notes = "",
  });

  Duration get meetingDuration {
    if (checkoutTime == null) return Duration.zero;
    return checkoutTime!.difference(checkInTime);
  }

  VisitLogModel copyWith({
    String? notes,
    DateTime? checkoutTime,
    String? status,
  }) {
    return VisitLogModel(
      id: id,
      photoUrl: photoUrl,
      name: name,
      mobile: mobile,
      officer: officer,
      reason: reason,
      token: token,
      checkInTime: checkInTime,
      checkoutTime: checkoutTime ?? this.checkoutTime,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }
}
