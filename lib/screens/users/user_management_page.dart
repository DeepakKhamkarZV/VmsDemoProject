import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/user_controller.dart';
import '../../models/user_model.dart';

class UserManagementPage extends StatelessWidget {
  UserManagementPage({super.key});
  final UserController c = Get.put(UserController());
  final RxString searchQuery = ''.obs;

  @override
  Widget build(BuildContext context) {
    Future<void> openEditor({UserModel? user}) async {
      final name = TextEditingController(text: user?.name ?? '');
      final email = TextEditingController(text: user?.email ?? '');
      final mobile = TextEditingController(text: user?.mobile ?? '');
      final dept = TextEditingController(text: user?.department ?? '');
      final password = TextEditingController();
      final role = ValueNotifier<String>(user?.role ?? 'officer');

      await Get.dialog(
        Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Container(
            padding: const EdgeInsets.all(24),
            constraints: const BoxConstraints(maxWidth: 420),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    user == null ? 'Add New User' : 'Edit User',
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  _ModernTextField(controller: name, label: 'Name'),
                  const SizedBox(height: 14),
                  _ModernTextField(controller: email, label: 'Email'),
                  const SizedBox(height: 14),
                  _ModernTextField(
                      controller: mobile,
                      label: 'Mobile',
                      keyboardType: TextInputType.phone),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Role',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700])),
                  ),
                  const SizedBox(height: 8),
                  ValueListenableBuilder<String>(
                    valueListenable: role,
                    builder: (_, selectedRole, __) => Wrap(
                      spacing: 10,
                      children: ['admin', 'officer', 'receptionist'].map((r) {
                        final isSelected = r == selectedRole;
                        return ChoiceChip(
                          label: Text(r[0].toUpperCase() + r.substring(1)),
                          selected: isSelected,
                          selectedColor: Colors.blue.shade100,
                          backgroundColor: Colors.grey.shade200,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.blue.shade900
                                : Colors.grey.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                          onSelected: (_) => role.value = r,
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _ModernTextField(controller: dept, label: 'Department'),
                  const SizedBox(height: 14),
                  if (user == null)
                    _ModernTextField(
                        controller: password,
                        label: 'Password',
                        obscureText: true),
                  if (user == null) const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: const Text('Cancel'),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.grey[700],
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () async {
                          if (user == null) {
                            await c.addStaffUser(
                              name: name.text.trim(),
                              email: email.text.trim(),
                              mobile: mobile.text.trim(),
                              role: role.value,
                              department: dept.text.trim(),
                              password: password.text.trim(),
                            );
                          } else {
                            final userData = {
                              "name": name.text.trim(),
                              "email": email.text.trim(),
                              "mobile": mobile.text.trim(),
                              "role": role.value,
                              "department": dept.text.trim(),
                              "password": password.text.trim()
                            };
                            await c.updateUser(user.id, userData);
                            await c.fetchAllUsers();
                          }
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        child: Text(user == null ? 'Save' : 'Update'),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          IconButton(
              onPressed: c.fetchAllUsers, icon: const Icon(Icons.refresh)),
          IconButton(
              onPressed: () => openEditor(),
              icon: const Icon(Icons.person_add_alt_1)),
        ],
      ),
      body: Container(
        color: Colors.grey[100],
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search users...',
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (val) =>
                    searchQuery.value = val.trim().toLowerCase(),
              ),
            ),
            Expanded(
              child: Obx(() {
                if (c.loading.value)
                  return const Center(child: CircularProgressIndicator());
                final filteredUsers = searchQuery.value.isEmpty
                    ? c.users
                    : c.users
                        .where((u) =>
                            u.name.toLowerCase().contains(searchQuery.value) ||
                            u.email.toLowerCase().contains(searchQuery.value) ||
                            u.mobile
                                .toLowerCase()
                                .contains(searchQuery.value) ||
                            u.department
                                .toLowerCase()
                                .contains(searchQuery.value) ||
                            u.role.toLowerCase().contains(searchQuery.value))
                        .toList();
                if (filteredUsers.isEmpty)
                  return const Center(child: Text('No users found'));

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredUsers.length,
                  itemBuilder: (_, i) {
                    final u = filteredUsers[i];
                    return _UserCard(
                        user: u,
                        onEdit: () => openEditor(user: u),
                        onDelete: () async {
                          final ok = await Get.dialog<bool>(
                            AlertDialog(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                              title: const Text('Delete User'),
                              content: Text('Delete ${u.name}?'),
                              actions: [
                                TextButton(
                                    onPressed: () => Get.back(result: false),
                                    child: const Text('Cancel')),
                                ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.redAccent,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                    ),
                                    onPressed: () => Get.back(result: true),
                                    child: const Text('Delete')),
                              ],
                            ),
                          );
                          if (ok == true) await c.deleteUser(u.id);
                        });
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModernTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final TextInputType? keyboardType;
  const _ModernTextField({
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      style: const TextStyle(fontSize: 16),
    );
  }
}

class _UserCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _UserCard({
    required this.user,
    required this.onEdit,
    required this.onDelete,
  });

  Color _roleColor(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return Colors.redAccent;
      case 'officer':
        return Colors.blueAccent;
      case 'receptionist':
        return Colors.orangeAccent;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      color: Colors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.grey[200],
                child: Text(
                  user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('${user.email} \n📱${user.mobile}',
                        style: TextStyle(color: Colors.grey[700])),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: _roleColor(user.role).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            user.role,
                            style: TextStyle(
                              color: _roleColor(user.role),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(user.department,
                            style: TextStyle(
                                color: Colors.grey[600], fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  IconButton(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined),
                    color: Colors.blueAccent,
                    tooltip: 'Edit',
                  ),
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline),
                    color: Colors.redAccent,
                    tooltip: 'Delete',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
