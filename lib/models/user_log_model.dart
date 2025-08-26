class UserLogModel {
  final String name;
  final String role;
  final DateTime loginTime;
  final DateTime? logoutTime;
  final String profileImage;

  UserLogModel({
    required this.name,
    required this.role,
    required this.loginTime,
    this.logoutTime,
    required this.profileImage,
  });
}
