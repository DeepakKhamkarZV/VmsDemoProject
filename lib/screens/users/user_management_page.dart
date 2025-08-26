// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:vms_new/controllers/user_controller.dart';

// import '../../models/user_model.dart';

// class UserManagementPage extends StatelessWidget {
//   UserManagementPage({super.key});
//   final UserController c = Get.put(UserController());

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(UserController());

//     Future<void> openEditor({UserModel? user}) async {
//       final name = TextEditingController(text: user?.name ?? '');
//       final email = TextEditingController(text: user?.email ?? '');
//       final mobile = TextEditingController(text: user?.mobile ?? '');
//       final role = ValueNotifier<String>(user?.role ?? 'officer');
//       final dept = TextEditingController(text: user?.department ?? '');
//       final password = TextEditingController();

//       await Get.defaultDialog(
//         title: user == null ? 'Add User' : 'Edit User',
//         content: SingleChildScrollView(
//           child: Column(
//             children: [
//               TextField(
//                   controller: name,
//                   decoration: const InputDecoration(labelText: 'Name')),
//               const SizedBox(height: 8),
//               TextField(
//                   controller: email,
//                   decoration: const InputDecoration(labelText: 'Email')),
//               const SizedBox(height: 8),
//               TextField(
//                   controller: mobile,
//                   decoration: const InputDecoration(labelText: 'Mobile')),
//               const SizedBox(height: 8),
//               ValueListenableBuilder<String>(
//                 valueListenable: role,
//                 builder: (_, v, __) => DropdownButtonFormField<String>(
//                   value: v,
//                   items: const [
//                     DropdownMenuItem(value: 'admin', child: Text('Admin')),
//                     DropdownMenuItem(value: 'officer', child: Text('Officer')),
//                     DropdownMenuItem(
//                         value: 'receptionist', child: Text('Receptionist')),
//                   ],
//                   onChanged: (val) => role.value = val ?? 'officer',
//                   decoration: const InputDecoration(labelText: 'Role'),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               TextField(
//                   controller: dept,
//                   decoration: const InputDecoration(labelText: 'Department')),
//               const SizedBox(height: 8),
//               if (user == null) // password only while adding new user
//                 TextField(
//                   controller: password,
//                   obscureText: true,
//                   decoration: const InputDecoration(labelText: 'Password'),
//                 ),
//               const SizedBox(height: 12),
//               Row(mainAxisAlignment: MainAxisAlignment.end, children: [
//                 TextButton(
//                     onPressed: () => Get.back(), child: const Text('Cancel')),
//                 const SizedBox(width: 8),
//                 ElevatedButton(
//                     onPressed: () async {
//                       if (user == null) {
//                         /// ADD NEW USER
//                         await c.addStaffUser(
//                           name: name.text.trim(),
//                           email: email.text.trim(),
//                           mobile: mobile.text.trim(),
//                           role: role.value,
//                           department: dept.text.trim(),
//                           password: password.text.trim(),
//                         );
//                       } else {
//                         /// UPDATE EXISTING USER
//                         final userData = {
//                           "name": name.text.trim(),
//                           "email": email.text.trim(),
//                           "mobile": mobile.text.trim(),
//                           "role": role.value,
//                           "department": dept.text.trim(),
//                           "password": password.text.trim()
//                         };

//                         await c.updateUser(user.id, userData);
//                         await c.fetchAllUsers(); // refresh list
//                       }

//                       Get.back(); // close dialog
//                     },
//                     child: Text(user == null ? 'Save' : 'Update')),
//               ]),
//             ],
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('User Management (Admin)'),
//         actions: [
//           IconButton(
//               onPressed: c.fetchAllUsers, icon: const Icon(Icons.refresh)),
//           IconButton(
//               onPressed: () => openEditor(),
//               icon: const Icon(Icons.person_add_alt_1)),
//         ],
//       ),
//       body: Obx(() {
//         if (c.loading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (c.users.isEmpty) {
//           return const Center(child: Text('No users'));
//         }
//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: const Color(0xFFE5E7EB)),
//             ),
//             child: ListView.separated(
//               itemCount: c.users.length,
//               separatorBuilder: (_, __) => const Divider(height: 1),
//               itemBuilder: (_, i) {
//                 final u = c.users[i];
//                 return ListTile(
//                   leading: const Icon(Icons.person_outline),
//                   title: Text(u.name),
//                   subtitle: Text(
//                     '${u.email} • ${u.mobile} • ${u.role} • ${u.department}',
//                   ),
//                   trailing: Wrap(
//                     spacing: 8,
//                     children: [
//                       IconButton(
//                         onPressed: () => openEditor(user: u),
//                         icon: const Icon(Icons.edit_outlined),
//                       ),
//                       IconButton(
//                         onPressed: () async {
//                           final ok = await Get.dialog<bool>(
//                             AlertDialog(
//                               title: const Text('Delete User'),
//                               content: Text('Delete ${u.name}?'),
//                               actions: [
//                                 TextButton(
//                                   onPressed: () => Get.back(result: false),
//                                   child: const Text('Cancel'),
//                                 ),
//                                 ElevatedButton(
//                                   onPressed: () => Get.back(result: true),
//                                   child: const Text('Delete'),
//                                 ),
//                               ],
//                             ),
//                           );
//                           if (ok == true) {
//                             // implement delete later
//                             await c.deleteUser(u.id);
//                           }
//                         },
//                         icon: const Icon(Icons.delete_outline),
//                         color: Colors.red,
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/user_controller.dart';
import '../../models/user_model.dart';

class UserManagementPage extends StatelessWidget {
  UserManagementPage({super.key});
  final UserController c = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    // Future<void> openEditor({UserModel? user}) async {
    //   final name = TextEditingController(text: user?.name ?? '');
    //   final email = TextEditingController(text: user?.email ?? '');
    //   final mobile = TextEditingController(text: user?.mobile ?? '');
    //   final role = ValueNotifier<String>(user?.role ?? 'officer');
    //   final dept = TextEditingController(text: user?.department ?? '');
    //   final password = TextEditingController();

    //   await Get.defaultDialog(
    //     title: user == null ? 'Add User' : 'Edit User',
    //     content: SingleChildScrollView(
    //       child: Column(
    //         children: [
    //           TextField(
    //               controller: name,
    //               decoration: const InputDecoration(labelText: 'Name')),
    //           const SizedBox(height: 8),
    //           TextField(
    //               controller: email,
    //               decoration: const InputDecoration(labelText: 'Email')),
    //           const SizedBox(height: 8),
    //           TextField(
    //               controller: mobile,
    //               decoration: const InputDecoration(labelText: 'Mobile')),
    //           const SizedBox(height: 8),
    //           ValueListenableBuilder<String>(
    //             valueListenable: role,
    //             builder: (_, v, __) => DropdownButtonFormField<String>(
    //               value: v,
    //               items: const [
    //                 DropdownMenuItem(value: 'admin', child: Text('Admin')),
    //                 DropdownMenuItem(value: 'officer', child: Text('Officer')),
    //                 DropdownMenuItem(
    //                     value: 'receptionist', child: Text('Receptionist')),
    //               ],
    //               onChanged: (val) => role.value = val ?? 'officer',
    //               decoration: const InputDecoration(labelText: 'Role'),
    //             ),
    //           ),
    //           const SizedBox(height: 8),
    //           TextField(
    //               controller: dept,
    //               decoration: const InputDecoration(labelText: 'Department')),
    //           const SizedBox(height: 8),
    //           if (user == null)
    //             TextField(
    //                 controller: password,
    //                 obscureText: true,
    //                 decoration: const InputDecoration(labelText: 'Password')),
    //           const SizedBox(height: 12),
    //           Row(mainAxisAlignment: MainAxisAlignment.end, children: [
    //             TextButton(
    //                 onPressed: () => Get.back(), child: const Text('Cancel')),
    //             const SizedBox(width: 8),
    //             ElevatedButton(
    //               onPressed: () async {
    //                 if (user == null) {
    //                   await c.addStaffUser(
    //                     name: name.text.trim(),
    //                     email: email.text.trim(),
    //                     mobile: mobile.text.trim(),
    //                     role: role.value,
    //                     department: dept.text.trim(),
    //                     password: password.text.trim(),
    //                   );
    //                 } else {
    //                   final userData = {
    //                     "name": name.text.trim(),
    //                     "email": email.text.trim(),
    //                     "mobile": mobile.text.trim(),
    //                     "role": role.value,
    //                     "department": dept.text.trim(),
    //                     "password": password.text.trim()
    //                   };
    //                   await c.updateUser(user.id, userData);
    //                   await c.fetchAllUsers();
    //                 }
    //                 Get.back();
    //               },
    //               child: Text(user == null ? 'Save' : 'Update'),
    //             ),
    //           ]),
    //         ],
    //       ),
    //     ),
    //   );
    // }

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
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Container(
            padding: const EdgeInsets.all(16),
            constraints: const BoxConstraints(maxWidth: 400),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    user == null ? 'Add New User' : 'Edit User',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  // Name
                  TextField(
                    controller: name,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Email
                  TextField(
                    controller: email,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Mobile
                  TextField(
                    controller: mobile,
                    decoration: const InputDecoration(
                      labelText: 'Mobile',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 12),

                  // Role selector chips
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Role',
                          style: TextStyle(fontWeight: FontWeight.bold))),
                  const SizedBox(height: 6),
                  ValueListenableBuilder<String>(
                    valueListenable: role,
                    builder: (_, selectedRole, __) => Wrap(
                      spacing: 8,
                      children: ['admin', 'officer', 'receptionist'].map((r) {
                        final isSelected = r == selectedRole;
                        return ChoiceChip(
                          label: Text(r[0].toUpperCase() + r.substring(1)),
                          selected: isSelected,
                          selectedColor: Colors.blue.shade200,
                          onSelected: (_) => role.value = r,
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Department
                  TextField(
                    controller: dept,
                    decoration: const InputDecoration(
                      labelText: 'Department',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Password (only for new user)
                  if (user == null)
                    TextField(
                      controller: password,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  if (user == null) const SizedBox(height: 12),

                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                          onPressed: () => Get.back(),
                          child: const Text('Cancel')),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () async {
                          if (user == null) {
                            // ADD
                            await c.addStaffUser(
                              name: name.text.trim(),
                              email: email.text.trim(),
                              mobile: mobile.text.trim(),
                              role: role.value,
                              department: dept.text.trim(),
                              password: password.text.trim(),
                            );
                          } else {
                            // UPDATE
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
        title: const Text('User Management'),
        actions: [
          IconButton(
              onPressed: c.fetchAllUsers, icon: const Icon(Icons.refresh)),
          IconButton(
              onPressed: () => openEditor(),
              icon: const Icon(Icons.person_add_alt_1)),
        ],
      ),
      body: Obx(() {
        if (c.loading.value)
          return const Center(child: CircularProgressIndicator());
        if (c.users.isEmpty) return const Center(child: Text('No users'));

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: c.users.length,
          itemBuilder: (_, i) {
            final u = c.users[i];
            return _UserCard(
                user: u,
                onEdit: () => openEditor(user: u),
                onDelete: () async {
                  final ok = await Get.dialog<bool>(
                    AlertDialog(
                      title: const Text('Delete User'),
                      content: Text('Delete ${u.name}?'),
                      actions: [
                        TextButton(
                            onPressed: () => Get.back(result: false),
                            child: const Text('Cancel')),
                        ElevatedButton(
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
    );
  }
}

class _UserCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _UserCard(
      {required this.user, required this.onEdit, required this.onDelete});

  Color _roleColor(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return Colors.red;
      case 'officer':
        return Colors.blue;
      case 'receptionist':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : '?'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('${user.email} • ${user.mobile}'),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _roleColor(user.role).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(user.role,
                              style: TextStyle(
                                  color: _roleColor(user.role),
                                  fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 8),
                        Text(user.department),
                      ],
                    ),
                  ],
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  IconButton(
                      onPressed: onEdit, icon: const Icon(Icons.edit_outlined)),
                  IconButton(
                      onPressed: onDelete,
                      icon: const Icon(Icons.delete_outline),
                      color: Colors.red),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
