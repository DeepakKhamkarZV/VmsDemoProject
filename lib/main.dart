// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'bindings/app_binding.dart';
// import 'routes/app_pages.dart';
// // import 'routes/app_routes.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await AppBinding().dependencies(); // Ensure SharedPreferences ready
//   runApp(const VmsApp());
// }

// class VmsApp extends StatelessWidget {
//   const VmsApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: "Visitor Management System",
//       debugShowCheckedModeBanner: false,
//       initialBinding: AppBinding(),
//       // translations: AppTranslations(),
//       locale: const Locale('en', 'US'),
//       fallbackLocale: const Locale('en', 'US'),
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: Colors.blue,
//           secondary: Colors.orange,
//         ),
//         appBarTheme: const AppBarTheme(
//           centerTitle: true,
//         ),
//       ),
//       initialRoute: Routes.LOGIN,
//       getPages: AppPages.pages,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bindings/app_binding.dart';
import 'routes/app_pages.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await AppBinding().dependencies(); // Ensure SharedPreferences ready

//   // ✅ Check token before running app
//   final prefs = await SharedPreferences.getInstance();
//   final token = prefs.getString('token');

//   runApp(VmsApp(
//       initialRoute: token != null ? Routes.ADMIN_DASHBOARD : Routes.LOGIN));
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppBinding().dependencies(); // Ensure SharedPreferences ready

  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');
  final role = prefs.getString('role'); // ✅ stored during login

  String initialRoute;

  if (token == null) {
    // 🔹 Not logged in
    initialRoute = Routes.LOGIN;
  } else {
    // 🔹 Logged in, check role
    switch (role) {
      case 'admin':
        initialRoute = Routes.ADMIN_DASHBOARD;
        break;
      case 'officer':
        initialRoute = Routes.OFFICER_DASHBOARD;
        break;
      case 'receptionist':
        initialRoute = Routes.RECEPTIONIST_DASHBOARD;
        break;
      default:
        // If role is missing or invalid, go to login
        initialRoute = Routes.LOGIN;
    }
  }

  runApp(VmsApp(initialRoute: initialRoute));
}

class VmsApp extends StatelessWidget {
  final String initialRoute;
  const VmsApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Visitor Management System",
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          secondary: Colors.orange,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
        ),
      ),
      initialRoute: initialRoute, // ✅ Dynamic route
      getPages: AppPages.pages,
    );
  }
}
