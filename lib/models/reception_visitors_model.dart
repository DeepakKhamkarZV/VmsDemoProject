class ReceptionVisitorsModel {
  final bool status;
  final VisitorCounts counts;
  final VisitorData data;

  ReceptionVisitorsModel({
    required this.status,
    required this.counts,
    required this.data,
  });

  factory ReceptionVisitorsModel.fromJson(Map<String, dynamic> json) {
    return ReceptionVisitorsModel(
      status: json['status'] ?? false,
      counts: VisitorCounts.fromJson(json['counts'] ?? {}),
      data: VisitorData.fromJson(json['data'] ?? {}),
    );
  }
}

class VisitorCounts {
  final int pending;
  final int checkedIn;
  final int checkedOut;

  VisitorCounts({
    required this.pending,
    required this.checkedIn,
    required this.checkedOut,
  });

  factory VisitorCounts.fromJson(Map<String, dynamic> json) {
    return VisitorCounts(
      pending: json['pending'] ?? 0,
      checkedIn: json['checked_in'] ?? 0,
      checkedOut: json['checked_out'] ?? 0,
    );
  }
}

class VisitorData {
  final List<VisitorModel> pending;
  final List<VisitorModel> checkedIn;
  final List<VisitorModel> checkedOut;
  final List<OfficerToken> officerTokens;

  VisitorData({
    required this.pending,
    required this.checkedIn,
    required this.checkedOut,
    required this.officerTokens,
  });

  factory VisitorData.fromJson(Map<String, dynamic> json) {
    return VisitorData(
      pending: (json['pending'] as List<dynamic>?)
              ?.map((e) => VisitorModel.fromJson(e))
              .toList() ??
          [],
      checkedIn: (json['checkedIn'] as List<dynamic>?)
              ?.map((e) => VisitorModel.fromJson(e))
              .toList() ??
          [],
      checkedOut: (json['checkedOut'] as List<dynamic>?)
              ?.map((e) => VisitorModel.fromJson(e))
              .toList() ??
          [],
      officerTokens: (json['officerTokens'] as List<dynamic>?)
              ?.map((e) => OfficerToken.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class VisitorModel {
  final int id;
  final String name;
  final String mobile;
  final String email;
  final String organization;
  final int meetingWith;
  final String purpose;
  final String visitorType;
  final String? photo;
  final String? idProof;
  final String status;
  final String? rejectionMessage;
  final String? checkInTime;
  final String? checkOutTime;
  final int? queueNumber;
  final String? queueStatus;
  final int? checkedOutBy;
  final String? createdAt;
  final String? updatedAt;

  VisitorModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.organization,
    required this.meetingWith,
    required this.purpose,
    required this.visitorType,
    this.photo,
    this.idProof,
    required this.status,
    this.rejectionMessage,
    this.checkInTime,
    this.checkOutTime,
    this.queueNumber,
    this.queueStatus,
    this.checkedOutBy,
    this.createdAt,
    this.updatedAt,
  });

  factory VisitorModel.fromJson(Map<String, dynamic> json) {
    return VisitorModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      mobile: json['mobile'] ?? "",
      email: json['email'] ?? "",
      organization: json['organization'] ?? "",
      meetingWith: json['meeting_with'] ?? 0,
      purpose: json['purpose'] ?? "",
      visitorType: json['visitor_type'] ?? "visitor",
      photo: json['photo'],
      idProof: json['id_proof'],
      status: json['status'] ?? "pending",
      rejectionMessage: json['rejection_message'],
      checkInTime: json['check_in_time'],
      checkOutTime: json['check_out_time'],
      queueNumber: json['queue_number'],
      queueStatus: json['queue_status'],
      checkedOutBy: json['checked_out_by'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class OfficerToken {
  final int officerId;
  final String officerName;
  final List<VisitorModel> queue;
  final int? currentToken;
  final int? nextToken;

  OfficerToken({
    required this.officerId,
    required this.officerName,
    required this.queue,
    this.currentToken,
    this.nextToken,
  });

  factory OfficerToken.fromJson(Map<String, dynamic> json) {
    return OfficerToken(
      officerId: json['officer_id'] ?? 0,
      officerName: json['officer_name'] ?? "",
      queue: (json['queue'] as List<dynamic>?)
              ?.map((e) => VisitorModel.fromJson(e))
              .toList() ??
          [],
      currentToken: json['currentToken'],
      nextToken: json['nextToken'],
    );
  }
}
