// class VisitorModel {
//   final String id;
//   final String name;
//   final String mobile;
//   final String category;
//   final String reason;
//   final String photoPath;
//   final int token;

//   VisitorModel({
//     required this.id,
//     required this.name,
//     required this.mobile,
//     required this.category,
//     required this.reason,
//     required this.photoPath,
//     required this.token,
//   });

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "mobile": mobile,
//         "category": category,
//         "reason": reason,
//         "photoPath": photoPath,
//         "token": token,
//       };

//   factory VisitorModel.fromJson(Map<String, dynamic> json) => VisitorModel(
//         id: json['id'],
//         name: json['name'],
//         mobile: json['mobile'],
//         category: json['category'],
//         reason: json['reason'],
//         photoPath: json['photoPath'],
//         token: json['token'],
//       );
// }

class VisitorModel {
  final String id;
  final String name;
  final String mobile;
  final String category; // map from status
  final String reason; // map from purpose
  final String photoPath; // map from photo
  final int token; // use id or token logic
  final int? meetingWith; // officer ID for meeting

  VisitorModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.category,
    required this.reason,
    required this.photoPath,
    required this.token,
    this.meetingWith,
  });

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "mobile": mobile,
        "category": category,
        "reason": reason,
        "photoPath": photoPath,
        "token": token,
        "meetingWith": meetingWith,
      };

  factory VisitorModel.fromJson(Map<String, dynamic> json) => VisitorModel(
        id: json['id'].toString(),
        name: json['name'] ?? '',
        mobile: json['mobile'] ?? '',
        category: json['status'] ?? '', // mapping API status
        reason: json['purpose'] ?? '', // mapping API purpose
        photoPath: json['photo'] ?? '',
        token: json['id'] ?? 0, // using id as token
        meetingWith: json['meeting_with'] ?? json['officer_id'],
      );
}
