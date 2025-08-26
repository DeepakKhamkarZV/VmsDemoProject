// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../controllers/login_controller.dart';

// class LoginPage extends StatelessWidget {
//   const LoginPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final LoginController c = Get.put(LoginController());

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Login"),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: 400),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 // 🔹 Email
//                 TextField(
//                   controller: c.emailCtrl,
//                   decoration: InputDecoration(
//                     labelText: "Email",
//                     errorText:
//                         c.errorEmail.value.isEmpty ? null : c.errorEmail.value,
//                   ),
//                   keyboardType: TextInputType.emailAddress,
//                   onChanged: (_) => c.errorEmail.value = '',
//                 ),
//                 Obx(() => c.errorEmail.isNotEmpty
//                     ? Padding(
//                         padding: const EdgeInsets.only(top: 4),
//                         child: Text(c.errorEmail.value,
//                             style: const TextStyle(
//                                 color: Colors.red, fontSize: 12)),
//                       )
//                     : const SizedBox.shrink()),
//                 const SizedBox(height: 16),

//                 // 🔹 Password
//                 Obx(() => TextField(
//                       controller: c.passwordCtrl,
//                       obscureText: !c.showPassword.value,
//                       decoration: InputDecoration(
//                         labelText: "Password",
//                         errorText: c.errorPassword.value.isEmpty
//                             ? null
//                             : c.errorPassword.value,
//                         suffixIcon: IconButton(
//                           icon: Icon(c.showPassword.value
//                               ? Icons.visibility
//                               : Icons.visibility_off),
//                           onPressed: () {
//                             c.showPassword.value = !c.showPassword.value;
//                           },
//                         ),
//                       ),
//                       onChanged: (_) => c.errorPassword.value = '',
//                     )),
//                 Obx(() => c.errorPassword.isNotEmpty
//                     ? Padding(
//                         padding: const EdgeInsets.only(top: 4),
//                         child: Text(c.errorPassword.value,
//                             style: const TextStyle(
//                                 color: Colors.red, fontSize: 12)),
//                       )
//                     : const SizedBox.shrink()),
//                 const SizedBox(height: 16),

//                 // 🔹 Role Dropdown
//                 Obx(() => DropdownButtonFormField<String>(
//                       value: c.role.value.isEmpty ? null : c.role.value,
//                       items: c.roles
//                           .map(
//                               (r) => DropdownMenuItem(value: r, child: Text(r)))
//                           .toList(),
//                       onChanged: (val) {
//                         c.role.value = val ?? '';
//                         c.errorRole.value = '';
//                       },
//                       decoration: InputDecoration(
//                         labelText: "Role",
//                         errorText: c.errorRole.value.isEmpty
//                             ? null
//                             : c.errorRole.value,
//                       ),
//                     )),
//                 const SizedBox(height: 24),

//                 // 🔹 Login Button
//                 Obx(() => ElevatedButton(
//                       onPressed: c.isLoading.value ? null : c.login,
//                       child: c.isLoading.value
//                           ? const SizedBox(
//                               width: 24,
//                               height: 24,
//                               child: CircularProgressIndicator(
//                                 color: Colors.white,
//                                 strokeWidth: 2,
//                               ))
//                           : const Text("Login"),
//                     )),

//                 const SizedBox(height: 16),

//                 // 🔹 Login Error
//                 Obx(() => c.loginError.isNotEmpty
//                     ? Text(
//                         c.loginError.value,
//                         style: const TextStyle(color: Colors.red, fontSize: 14),
//                         textAlign: TextAlign.center,
//                       )
//                     : const SizedBox.shrink()),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/login_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController c = Get.put(LoginController());
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 8,
                color: Colors.white,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 🔹 Title
                      Text(
                        "Welcome Back!",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Please login to continue",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),

                      // 🔹 Email
                      TextField(
                        controller: c.emailCtrl,
                        decoration: InputDecoration(
                          labelText: "Email",
                          prefixIcon: const Icon(Icons.email),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          errorText: c.errorEmail.value.isEmpty
                              ? null
                              : c.errorEmail.value,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        onChanged: (_) => c.errorEmail.value = '',
                      ),
                      const SizedBox(height: 16),

                      // 🔹 Password
                      Obx(
                        () => TextField(
                          controller: c.passwordCtrl,
                          obscureText: !c.showPassword.value,
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(Icons.lock),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                            suffixIcon: IconButton(
                              icon: Icon(c.showPassword.value
                                  ? Icons.visibility
                                  : Icons.visibility_off),
                              onPressed: () {
                                c.showPassword.value = !c.showPassword.value;
                              },
                            ),
                            errorText: c.errorPassword.value.isEmpty
                                ? null
                                : c.errorPassword.value,
                          ),
                          onChanged: (_) => c.errorPassword.value = '',
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 🔹 Role Dropdown
                      Obx(
                        () => DropdownButtonFormField<String>(
                          value: c.role.value.isEmpty ? null : c.role.value,
                          items: c.roles
                              .map((r) =>
                                  DropdownMenuItem(value: r, child: Text(r)))
                              .toList(),
                          onChanged: (val) {
                            c.role.value = val ?? '';
                            c.errorRole.value = '';
                          },
                          decoration: InputDecoration(
                            labelText: "Role",
                            prefixIcon: const Icon(Icons.person),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                            errorText: c.errorRole.value.isEmpty
                                ? null
                                : c.errorRole.value,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // 🔹 Login Button
                      Obx(
                        () => SizedBox(
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              backgroundColor: Colors.blue.shade700,
                            ),
                            onPressed: c.isLoading.value ? null : c.login,
                            child: c.isLoading.value
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    "Login",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 🔹 Login Error
                      Obx(() => c.loginError.isNotEmpty
                          ? Text(
                              c.loginError.value,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 14),
                              textAlign: TextAlign.center,
                            )
                          : const SizedBox.shrink()),

                      const SizedBox(height: 16),

                      // 🔹 Forgot Password
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
