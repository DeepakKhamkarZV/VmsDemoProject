// ✅ Mock Settings Model
import 'package:get/get.dart';

class SettingsModel {
  bool notifySms;
  bool notifyEmail;
  bool notifyPush;
  String? logoUrl;
  String badgeSize;

  SettingsModel({
    required this.notifySms,
    required this.notifyEmail,
    required this.notifyPush,
    this.logoUrl,
    required this.badgeSize,
  });

  SettingsModel copyWith({
    bool? notifySms,
    bool? notifyEmail,
    bool? notifyPush,
    String? logoUrl,
    String? badgeSize,
  }) {
    return SettingsModel(
      notifySms: notifySms ?? this.notifySms,
      notifyEmail: notifyEmail ?? this.notifyEmail,
      notifyPush: notifyPush ?? this.notifyPush,
      logoUrl: logoUrl ?? this.logoUrl,
      badgeSize: badgeSize ?? this.badgeSize,
    );
  }
}

// ✅ SettingsController
class SettingsController extends GetxController {
  var settings = Rxn<SettingsModel>();
  var loading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSettings();
  }

  void fetchSettings() async {
    loading.value = true;
    await Future.delayed(const Duration(seconds: 1)); // mock API
    settings.value = SettingsModel(
      notifySms: true,
      notifyEmail: true,
      notifyPush: true,
      logoUrl: null,
      badgeSize: 'medium',
    );
    loading.value = false;
  }

  void updateSettings(SettingsModel newSettings) {
    settings.value = newSettings;
  }
}
