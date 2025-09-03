import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/user_controller.dart';
import '../../models/user_model.dart';
import '../../res/colors.dart';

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

      // Validation state
      final nameError = RxString('');
      final emailError = RxString('');
      final mobileError = RxString('');
      final deptError = RxString('');
      final passwordError = RxString('');

      // Validation functions
      bool validateName() {
        if (name.text.trim().isEmpty) {
          nameError.value = 'Name is required';
          return false;
        }
        if (name.text.trim().length < 2) {
          nameError.value = 'Name must be at least 2 characters';
          return false;
        }
        nameError.value = '';
        return true;
      }

      bool validateEmail() {
        if (email.text.trim().isEmpty) {
          emailError.value = 'Email is required';
          return false;
        }
        final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
        if (!emailRegex.hasMatch(email.text.trim())) {
          emailError.value = 'Please enter a valid email address';
          return false;
        }
        emailError.value = '';
        return true;
      }

      bool validateMobile() {
        if (mobile.text.trim().isEmpty) {
          mobileError.value = 'Mobile number is required';
          return false;
        }
        // Remove any non-digit characters
        final cleanMobile = mobile.text.replaceAll(RegExp(r'[^\d]'), '');
        if (cleanMobile.length != 10) {
          mobileError.value = 'Mobile number must be exactly 10 digits';
          return false;
        }
        if (!cleanMobile.startsWith(RegExp(r'[6-9]'))) {
          mobileError.value = 'Mobile number should start with 6, 7, 8, or 9';
          return false;
        }
        mobileError.value = '';
        return true;
      }

      bool validateDepartment() {
        if (dept.text.trim().isEmpty) {
          deptError.value = 'Department is required';
          return false;
        }
        deptError.value = '';
        return true;
      }

      bool validatePassword() {
        if (user == null && password.text.trim().isEmpty) {
          passwordError.value = 'Password is required';
          return false;
        }
        if (user == null && password.text.trim().length < 6) {
          passwordError.value = 'Password must be at least 6 characters';
          return false;
        }
        passwordError.value = '';
        return true;
      }

      bool validateAll() {
        return validateName() &&
            validateEmail() &&
            validateMobile() &&
            validateDepartment() &&
            validatePassword();
      }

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
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    user == null ? 'Add New User' : 'Edit User',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Name Field
                  _ModernTextField(
                    controller: name,
                    label: 'Name *',
                    onChanged: (_) => validateName(),
                    errorText: nameError,
                  ),

                  const SizedBox(height: 14),

                  // Email Field
                  _ModernTextField(
                    controller: email,
                    label: 'Email *',
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (_) => validateEmail(),
                    errorText: emailError,
                  ),

                  const SizedBox(height: 14),

                  // Mobile Field
                  _ModernTextField(
                    controller: mobile,
                    label: 'Mobile *',
                    keyboardType: TextInputType.phone,
                    onChanged: (_) => validateMobile(),
                    errorText: mobileError,
                    maxLength: 10,
                    hintText: 'Enter 10 digit mobile number',
                  ),

                  const SizedBox(height: 14),

                  // Role Selection
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Role *',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textSecondary,
                      ),
                    ),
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
                          selectedColor: AppColors.primary.withOpacity(0.2),
                          backgroundColor: AppColors.bgSecondary,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                          onSelected: (_) => role.value = r,
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Department Field
                  _ModernTextField(
                    controller: dept,
                    label: 'Department *',
                    onChanged: (_) => validateDepartment(),
                    errorText: deptError,
                  ),

                  const SizedBox(height: 14),

                  // Password Field (only for new users)
                  if (user == null) ...[
                    _ModernTextField(
                      controller: password,
                      label: 'Password *',
                      obscureText: true,
                      onChanged: (_) => validatePassword(),
                      errorText: passwordError,
                      hintText: 'Minimum 6 characters',
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: AppColors.subtext),
                        ),
                        style: TextButton.styleFrom(
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () async {
                          if (validateAll()) {
                            try {
                              if (user == null) {
                                await c.addStaffUser(
                                  name: name.text.trim(),
                                  email: email.text.trim(),
                                  mobile: mobile.text.trim(),
                                  role: role.value,
                                  department: dept.text.trim(),
                                  password: password.text.trim(),
                                );
                                Get.snackbar(
                                  'Success',
                                  'User added successfully',
                                  backgroundColor: AppColors.success,
                                  colorText: AppColors.white,
                                  snackPosition: SnackPosition.TOP,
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
                                Get.snackbar(
                                  'Success',
                                  'User updated successfully',
                                  backgroundColor: AppColors.success,
                                  colorText: AppColors.white,
                                  snackPosition: SnackPosition.TOP,
                                );
                              }
                              Get.back();
                            } catch (e) {
                              Get.snackbar(
                                'Error',
                                'Failed to ${user == null ? 'add' : 'update'} user: $e',
                                backgroundColor: AppColors.danger,
                                colorText: AppColors.white,
                                snackPosition: SnackPosition.TOP,
                              );
                            }
                          } else {
                            Get.snackbar(
                              'Validation Error',
                              'Please fix the errors in the form',
                              backgroundColor: AppColors.warning,
                              colorText: AppColors.white,
                              snackPosition: SnackPosition.TOP,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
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
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(
          'User Management',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        backgroundColor: AppColors.white,
        elevation: 1,
        actions: [
          IconButton(
            onPressed: c.fetchAllUsers,
            icon: Icon(Icons.refresh, color: AppColors.primary),
            tooltip: 'Refresh',
          ),
          IconButton(
            onPressed: () => openEditor(),
            icon: Icon(Icons.person_add_alt_1, color: AppColors.primary),
            tooltip: 'Add User',
          ),
        ],
      ),
      body: Container(
        color: AppColors.bg,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search users...',
                  prefixIcon: Icon(Icons.search, color: AppColors.subtext),
                  filled: true,
                  fillColor: AppColors.white,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.primary, width: 2),
                  ),
                ),
                onChanged: (val) =>
                    searchQuery.value = val.trim().toLowerCase(),
              ),
            ),
            Expanded(
              child: Obx(() {
                if (c.loading.value) {
                  return Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                final filteredUsers = searchQuery.value.isEmpty
                    ? c.users
                    : c.users
                        .where((u) =>
                            u.name.toLowerCase().contains(searchQuery.value) ||
                            u.email.toLowerCase().contains(searchQuery.value) ||
                            u.mobile.contains(searchQuery.value))
                        .toList();

                if (filteredUsers.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: AppColors.subtext,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          searchQuery.value.isEmpty
                              ? 'No users found'
                              : 'No matching users',
                          style: TextStyle(
                            color: AppColors.subtext,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredUsers.length,
                  itemBuilder: (context, i) {
                    final u = filteredUsers[i];
                    return _UserCard(
                      user: u,
                      onEdit: () => openEditor(user: u),
                      onDelete: () => _showDeleteConfirmation(u),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(UserModel user) {
    Get.dialog(
      AlertDialog(
        title: Text(
          'Delete User',
          style: TextStyle(color: AppColors.text),
        ),
        content: Text(
          'Are you sure you want to delete ${user.name}? This action cannot be undone.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.subtext),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await c.deleteUser(user.id);
                Get.back();
                Get.snackbar(
                  'Success',
                  'User deleted successfully',
                  backgroundColor: AppColors.success,
                  colorText: AppColors.white,
                  snackPosition: SnackPosition.TOP,
                );
              } catch (e) {
                Get.snackbar(
                  'Error',
                  'Failed to delete user: $e',
                  backgroundColor: AppColors.danger,
                  colorText: AppColors.white,
                  snackPosition: SnackPosition.TOP,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
              foregroundColor: AppColors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _ModernTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? hintText;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final RxString errorText;

  const _ModernTextField({
    required this.controller,
    required this.label,
    required this.errorText,
    this.obscureText = false,
    this.keyboardType,
    this.hintText,
    this.maxLength,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              maxLength: maxLength,
              onChanged: onChanged,
              decoration: InputDecoration(
                labelText: label,
                hintText: hintText,
                filled: true,
                fillColor: AppColors.bgSecondary,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.danger, width: 2),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.danger, width: 2),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                counterText: '', // Hide character counter
              ),
              style: const TextStyle(fontSize: 16),
            ),
            if (errorText.value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 8),
                child: Text(
                  errorText.value,
                  style: TextStyle(
                    color: AppColors.danger,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ));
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
        return AppColors.adminColor;
      case 'officer':
        return AppColors.officerColor;
      case 'receptionist':
        return AppColors.receptionistColor;
      default:
        return AppColors.subtext;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      color: AppColors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: Text(
                  user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${user.email} \n📱${user.mobile}',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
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
                        Text(
                          user.department,
                          style: TextStyle(
                            color: AppColors.subtext,
                            fontSize: 13,
                          ),
                        ),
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
                    color: AppColors.primary,
                    tooltip: 'Edit',
                  ),
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline),
                    color: AppColors.danger,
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
