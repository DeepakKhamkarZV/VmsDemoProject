// import 'package:flutter/widgets.dart';
// import 'package:get/get.dart';
// import '../controllers/auth_controller.dart';
// import '../routes/app_routes.dart';

// class RouteGuard extends GetMiddleware {
//   @override
//   int? priority = 1;

//   @override
//   RouteSettings? redirect(String? route) {
//     final auth = Get.find<AuthController>();
//     if (!auth.isLoggedIn.value) {
//       return const RouteSettings(name: AppRoutes.login);
//     }
//     return null;
//   }
// }
