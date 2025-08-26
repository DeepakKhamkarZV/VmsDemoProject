import 'package:get/get.dart';
import '../models/user_log_model.dart';

class UserLogController extends GetxController {
  var userLogs = <UserLogModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserLogs();
  }

  Future<void> fetchUserLogs() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1)); // mock delay

    userLogs.value = [
      UserLogModel(
        name: "Deepak Khamkar",
        role: "Admin",
        loginTime: DateTime.now().subtract(const Duration(hours: 3)),
        logoutTime: DateTime.now().subtract(const Duration(hours: 1)),
        profileImage: "https://i.pravatar.cc/150?img=3", // sample profile
      ),
      UserLogModel(
        name: "Aarav Sharma",
        role: "Officer",
        loginTime: DateTime.now().subtract(const Duration(hours: 2)),
        logoutTime: null,
        profileImage: "https://i.pravatar.cc/150?img=7",
      ),
      UserLogModel(
        name: "Riya Patel",
        role: "Staff",
        loginTime: DateTime.now().subtract(const Duration(hours: 5)),
        logoutTime: DateTime.now().subtract(const Duration(hours: 2)),
        profileImage: "https://i.pravatar.cc/150?img=15",
      ),
    ];

    isLoading.value = false;
  }
}
