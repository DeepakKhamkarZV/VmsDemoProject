// class Visitor {
//   final String id;
//   final String name;
//   final String mobile;
//   final String category;
//   final String reason;
//   final String photoPath;

//   Visitor({
//     required this.id,
//     required this.name,
//     required this.mobile,
//     required this.category,
//     required this.reason,
//     required this.photoPath,
//   });

//   factory Visitor.fromJson(Map<String, dynamic> json) {
//     return Visitor(
//       id: json['id'] ?? '',
//       name: json['name'] ?? '',
//       mobile: json['mobile'] ?? '',
//       category: json['category'] ?? '',
//       reason: json['reason'] ?? '',
//       photoPath: json['photoPath'] ?? '',
//     );
//   }
// }

// class Token {
//   final String id;
//   final String status; // pending, inProgress, completed, rejected
//   final Visitor visitor;

//   Token({
//     required this.id,
//     required this.status,
//     required this.visitor,
//   });

//   factory Token.fromJson(Map<String, dynamic> json) {
//     return Token(
//       id: json['id'].toString(),
//       status: json['status'] ?? 'pending',
//       visitor: Visitor.fromJson(json['visitor'] ?? {}),
//     );
//   }
// }

class VisitorResponseModel {
  final bool status;
  final String message;
  final List<VisitorDataModel> data;

  VisitorResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory VisitorResponseModel.fromJson(Map<String, dynamic> json) {
    return VisitorResponseModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => VisitorDataModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "data": data.map((e) => e.toJson()).toList(),
    };
  }
}

class VisitorDataModel {
  final int id;
  final String name;
  final String mobile;
  final String? email;
  final String? organization;
  final int? meetingWith;
  final String? purpose;
  final String? photo;
  final String? idProof;
  final String? status;
  final int? checkedOutBy;
  final String? rejectionMessage;
  final String? checkInTime;
  final String? checkOutTime;
  final String? createdAt;
  final String? updatedAt;
  final OfficerModel? officer;

  VisitorDataModel({
    required this.id,
    required this.name,
    required this.mobile,
    this.email,
    this.organization,
    this.meetingWith,
    this.purpose,
    this.photo,
    this.idProof,
    this.status,
    this.checkedOutBy,
    this.rejectionMessage,
    this.checkInTime,
    this.checkOutTime,
    this.createdAt,
    this.updatedAt,
    this.officer,
  });

  factory VisitorDataModel.fromJson(Map<String, dynamic> json) {
    return VisitorDataModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      email: json['email'],
      organization: json['organization'],
      meetingWith: json['meeting_with'],
      purpose: json['purpose'],
      photo: json['photo'],
      idProof: json['id_proof'],
      status: json['status'],
      checkedOutBy: json['checked_out_by'],
      rejectionMessage: json['rejection_message'],
      checkInTime: json['check_in_time'],
      checkOutTime: json['check_out_time'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      officer: json['officer'] != null
          ? OfficerModel.fromJson(json['officer'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "mobile": mobile,
      "email": email,
      "organization": organization,
      "meeting_with": meetingWith,
      "purpose": purpose,
      "photo": photo,
      "id_proof": idProof,
      "status": status,
      "checked_out_by": checkedOutBy,
      "rejection_message": rejectionMessage,
      "check_in_time": checkInTime,
      "check_out_time": checkOutTime,
      "created_at": createdAt,
      "updated_at": updatedAt,
      "officer": officer?.toJson(),
    };
  }
}

class OfficerModel {
  final int id;
  final String name;
  final String email;
  final String mobile;
  final String role;
  final String department;
  final String? createdAt;
  final String? updatedAt;

  OfficerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.role,
    required this.department,
    this.createdAt,
    this.updatedAt,
  });

  factory OfficerModel.fromJson(Map<String, dynamic> json) {
    return OfficerModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'] ?? '',
      role: json['role'] ?? '',
      department: json['department'] ?? '',
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "mobile": mobile,
      "role": role,
      "department": department,
      "created_at": createdAt,
      "updated_at": updatedAt,
    };
  }
}
