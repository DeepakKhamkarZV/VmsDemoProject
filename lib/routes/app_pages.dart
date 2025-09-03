import 'package:get/get.dart';
import 'package:vms_new/screens/checkin/qr_checkin_page.dart';
import 'package:vms_new/screens/checkin/visitor_checkin_page.dart';
import 'package:vms_new/screens/dashboard/admin/admin_dashboard.dart';
import 'package:vms_new/screens/reports/reports_page.dart';
import 'package:vms_new/screens/user_logs/user_log_page.dart';
import 'package:vms_new/screens/users/user_management_page.dart';

import '../screens/auth/login_page.dart';
import '../screens/checkin/checkin_page.dart';
import '../screens/dashboard/officer/officer_dashboard.dart';
import '../screens/dashboard/reception/reception_dashboard.dart';
import '../screens/dashboard/reception/view_visitors.dart';
import '../screens/settings/system_settings_page.dart';
import '../filter_screen.dart';
import '../screens/visitors/visitor_logs_page.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.LOGIN, page: () => LoginPage()),
    GetPage(name: Routes.ADMIN_DASHBOARD, page: () => AdminDashboard()),
    GetPage(name: Routes.OFFICER_DASHBOARD, page: () => OfficerDashboard()),
    GetPage(
        name: Routes.RECEPTIONIST_DASHBOARD, page: () => ReceptionDashboard()),
    GetPage(name: Routes.CHECKIN, page: () => CheckinPage()),
    GetPage(name: Routes.USERS, page: () => UserManagementPage()),
    GetPage(name: Routes.SETTINGS, page: () => const SystemSettingsPage()),
    GetPage(name: Routes.REPORTS, page: () => ReportsPage()),
    GetPage(name: Routes.QR_CHECKIN, page: () => QrCheckinPage(qrData: '')),
    GetPage(name: Routes.VISITOR_CHECKIN, page: () => VisitorCheckInPage()),
    GetPage(name: Routes.VISITOR_DASHBOARD, page: () => VisitorDashboard()),
    GetPage(name: Routes.VIEW_VISITORS, page: () => VisitorDashboard()),
    GetPage(
      name: Routes.USER_LOGS,
      page: () => const UserLogPage(),
    ),
    GetPage(name: Routes.FILTER_SCREEN, page: () => const FilterScreen()),
    GetPage(name: Routes.VISITOR_LOGS, page: () => const VisitorLogsPage()),
    // GetPage(name: Routes.VISITORS, page: () => VisitorsListPage()),
    // GetPage(name: Routes.PROFILE, page: () => ProfilePage()),
    // GetPage(name: Routes.ADMIN_REPORTS, page: () => AdminReportsPage()),
  ];
}
