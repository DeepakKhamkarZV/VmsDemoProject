import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/login_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController c = Get.put(LoginController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: c.emailCtrl,
              decoration: InputDecoration(
                labelText: "Email",
                errorText:
                    c.errorEmail.value.isEmpty ? null : c.errorEmail.value,
              ),
              keyboardType: TextInputType.emailAddress,
              onChanged: (_) => c.errorEmail.value = '',
            ),
            Obx(() => c.errorEmail.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(c.errorEmail.value,
                        style:
                            const TextStyle(color: Colors.red, fontSize: 12)),
                  )
                : const SizedBox.shrink()),
            const SizedBox(height: 16),
            TextField(
              controller: c.passwordCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                errorText: c.errorPassword.value.isEmpty
                    ? null
                    : c.errorPassword.value,
              ),
              onChanged: (_) => c.errorPassword.value = '',
            ),
            Obx(() => c.errorPassword.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(c.errorPassword.value,
                        style:
                            const TextStyle(color: Colors.red, fontSize: 12)),
                  )
                : const SizedBox.shrink()),
            const SizedBox(height: 16),
            Obx(() => DropdownButtonFormField<String>(
                  value: c.role.value.isEmpty ? null : c.role.value,
                  items: c.roles
                      .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                      .toList(),
                  onChanged: (val) {
                    c.role.value = val ?? '';
                    c.errorRole.value = '';
                  },
                  decoration: InputDecoration(
                    labelText: "Role",
                    errorText:
                        c.errorRole.value.isEmpty ? null : c.errorRole.value,
                  ),
                )),
            const SizedBox(height: 24),
            Obx(() => ElevatedButton(
                  onPressed: c.isLoading.value ? null : c.login,
                  child: c.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Login"),
                )),
            const SizedBox(height: 16),
            Obx(() => c.loginError.isNotEmpty
                ? Text(c.loginError.value,
                    style: const TextStyle(color: Colors.red, fontSize: 14),
                    textAlign: TextAlign.center)
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
