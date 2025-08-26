class StaffUserModel {
  final int? id;
  final String name;
  final String email;
  final String mobile;
  final String role;
  final String department;
  final String? createdAt;
  final String? updatedAt;

  StaffUserModel({
    this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.role,
    required this.department,
    this.createdAt,
    this.updatedAt,
  });

  factory StaffUserModel.fromJson(Map<String, dynamic> json) {
    return StaffUserModel(
      id: json['id'],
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
