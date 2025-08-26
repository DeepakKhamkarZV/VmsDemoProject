class RequestedVisitedModel {
  final int id;
  final String name;
  final String mobile;
  final String? email;
  final String? organization;
  final int meetingWith;
  final String purpose;
  final String? photo; // server path or null
  final String? idProof; // server path or null
  final String status; // pending | approved | rejected
  final int? checkedOutBy;
  final String? rejectionMessage;
  final String? checkInTime; // e.g. "2025-08-21 10:49:35"
  final String? checkOutTime; // nullable
  final DateTime createdAt;
  final DateTime updatedAt;
  final OfficerModel officer;

  RequestedVisitedModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.organization,
    required this.meetingWith,
    required this.purpose,
    required this.photo,
    required this.idProof,
    required this.status,
    required this.checkedOutBy,
    required this.rejectionMessage,
    required this.checkInTime,
    required this.checkOutTime,
    required this.createdAt,
    required this.updatedAt,
    required this.officer,
  });

  factory RequestedVisitedModel.fromJson(Map<String, dynamic> j) {
    return RequestedVisitedModel(
      id: j['id'] as int,
      name: j['name'] ?? '',
      mobile: j['mobile'] ?? '',
      email: j['email'],
      organization: j['organization'],
      meetingWith: (j['meeting_with'] ?? 0) as int,
      purpose: j['purpose'] ?? '',
      photo: j['photo'],
      idProof: j['id_proof'],
      status: j['status'] ?? 'pending',
      checkedOutBy: j['checked_out_by'],
      rejectionMessage: j['rejection_message'],
      checkInTime: j['check_in_time'],
      checkOutTime: j['check_out_time'],
      createdAt: DateTime.parse(j['created_at']),
      updatedAt: DateTime.parse(j['updated_at']),
      officer: OfficerModel.fromJson(j['officer'] ?? const {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'mobile': mobile,
        'email': email,
        'organization': organization,
        'meeting_with': meetingWith,
        'purpose': purpose,
        'photo': photo,
        'id_proof': idProof,
        'status': status,
        'checked_out_by': checkedOutBy,
        'rejection_message': rejectionMessage,
        'check_in_time': checkInTime,
        'check_out_time': checkOutTime,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
        'officer': officer.toJson(),
      };
}

class OfficerModel {
  final int id;
  final String name;
  final String email;
  final String mobile;
  final String role;
  final String? department;

  OfficerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.role,
    this.department,
  });

  factory OfficerModel.fromJson(Map<String, dynamic> j) => OfficerModel(
        id: (j['id'] ?? 0) as int,
        name: j['name'] ?? '',
        email: j['email'] ?? '',
        mobile: j['mobile'] ?? '',
        role: j['role'] ?? '',
        department: j['department'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'mobile': mobile,
        'role': role,
        'department': department,
      };
}
