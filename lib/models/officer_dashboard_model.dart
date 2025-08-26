// // models/officer_dashboard_model.dart
// class OfficerDashboardModel {
//   final Counts counts;
//   final List<VisitorNewModel> pendingVisitors;
//   final List<VisitorNewModel> checkedInVisitors;
//   final List<VisitorNewModel> checkedOutVisitors;

//   OfficerDashboardModel({
//     required this.counts,
//     required this.pendingVisitors,
//     required this.checkedInVisitors,
//     required this.checkedOutVisitors,
//   });

//   factory OfficerDashboardModel.fromJson(Map<String, dynamic> json) {
//     return OfficerDashboardModel(
//       counts: Counts.fromJson(json['counts']),
//       pendingVisitors: (json['pendingVisitors'] as List<dynamic>)
//           .map((e) => VisitorNewModel.fromJson(e))
//           .toList(),
//       checkedInVisitors: (json['checkedInVisitors'] as List<dynamic>)
//           .map((e) => VisitorNewModel.fromJson(e))
//           .toList(),
//       checkedOutVisitors: (json['checkedOutVisitors'] as List<dynamic>)
//           .map((e) => VisitorNewModel.fromJson(e))
//           .toList(),
//     );
//   }
// }

// class Counts {
//   final int pending;
//   final int checkedIn;
//   final int checkedOut;

//   Counts({
//     required this.pending,
//     required this.checkedIn,
//     required this.checkedOut,
//   });

//   factory Counts.fromJson(Map<String, dynamic> json) {
//     return Counts(
//       pending: json['pending'] ?? 0,
//       checkedIn: json['checked_in'] ?? 0,
//       checkedOut: json['checked_out'] ?? 0,
//     );
//   }
// }

// class VisitorNewModel {
//   final int id;
//   final String name;
//   final String mobile;
//   final String email;
//   final String organization;
//   final int meetingWith;
//   final String purpose;
//   final String? photo;
//   final String? idProof;
//   final String status;
//   final String? checkInTime;
//   final String? checkOutTime;

//   VisitorNewModel({
//     required this.id,
//     required this.name,
//     required this.mobile,
//     required this.email,
//     required this.organization,
//     required this.meetingWith,
//     required this.purpose,
//     this.photo,
//     this.idProof,
//     required this.status,
//     this.checkInTime,
//     this.checkOutTime,
//   });

//   factory VisitorNewModel.fromJson(Map<String, dynamic> json) {
//     return VisitorNewModel(
//       id: json['id'],
//       name: json['name'] ?? "",
//       mobile: json['mobile'] ?? "",
//       email: json['email'] ?? "",
//       organization: json['organization'] ?? "",
//       meetingWith: json['meeting_with'] ?? 0,
//       purpose: json['purpose'] ?? "",
//       photo: json['photo'],
//       idProof: json['id_proof'],
//       status: json['status'] ?? "pending",
//       checkInTime: json['check_in_time'],
//       checkOutTime: json['check_out_time'],
//     );
//   }
// }

// models/officer_dashboard_model.dart
class OfficerDashboardModel {
  final Counts counts;
  final List<VisitorNewModel> pendingVisitors;
  final List<VisitorNewModel> checkedInVisitors;
  final List<VisitorNewModel> checkedOutVisitors;
  final int currentToken;
  final int nextToken;

  OfficerDashboardModel({
    required this.counts,
    required this.pendingVisitors,
    required this.checkedInVisitors,
    required this.checkedOutVisitors,
    required this.currentToken,
    required this.nextToken,
  });

  factory OfficerDashboardModel.fromJson(Map<String, dynamic> json) {
    return OfficerDashboardModel(
      counts: Counts.fromJson(json['counts']),
      pendingVisitors: (json['pendingVisitors'] as List<dynamic>)
          .map((e) => VisitorNewModel.fromJson(e))
          .toList(),
      checkedInVisitors: (json['checkedInVisitors'] as List<dynamic>)
          .map((e) => VisitorNewModel.fromJson(e))
          .toList(),
      checkedOutVisitors: (json['checkedOutVisitors'] as List<dynamic>)
          .map((e) => VisitorNewModel.fromJson(e))
          .toList(),
      currentToken: json['currentToken'] ?? 0,
      nextToken: json['nextToken'] ?? 0,
    );
  }
}

class Counts {
  final int pending;
  final int checkedIn;
  final int checkedOut;

  Counts({
    required this.pending,
    required this.checkedIn,
    required this.checkedOut,
  });

  factory Counts.fromJson(Map<String, dynamic> json) {
    return Counts(
      pending: json['pending'] ?? 0,
      checkedIn: json['checked_in'] ?? 0,
      checkedOut: json['checked_out'] ?? 0,
    );
  }
}

class VisitorNewModel {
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

  VisitorNewModel({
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

  factory VisitorNewModel.fromJson(Map<String, dynamic> json) {
    return VisitorNewModel(
      id: json['id'],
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
