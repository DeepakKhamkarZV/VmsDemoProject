// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:vms_new/res/styles.dart';

// import '../../controllers/settings_controller.dart';

// class SystemSettingsPage extends StatelessWidget {
//   const SystemSettingsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(SettingsController());

//     return Scaffold(
//       appBar: AppBar(title: const Text('System Settings')),
//       body: Obx(() {
//         // if (c.loading.value || c.settings.value == null) {
//         //   return const Center(child: CircularProgressIndicator());
//         // }
//         // final s = c.settings.value!;
//         final badgeSizes = ['small', 'medium', 'large'];

//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: ListView(
//             children: [
//               Text('Notifications', style: AppText.h2),
//               const SizedBox(height: 8),
//               // SwitchListTile(
//               //   title: const Text('SMS'),
//               //   value: s.notifySms,
//               //   onChanged: (v) => c.updateSettings(s.copyWith(notifySms: v)),
//               // ),
//               // SwitchListTile(
//               //   title: const Text('Email'),
//               //   value: s.notifyEmail,
//               //   onChanged: (v) => c.updateSettings(s.copyWith(notifyEmail: v)),
//               // ),
//               // SwitchListTile(
//               //   title: const Text('Push'),
//               //   value: s.notifyPush,
//               //   onChanged: (v) => c.updateSettings(s.copyWith(notifyPush: v)),
//               // ),
//               const SizedBox(height: 16),
//               Text('Branding', style: AppText.h2),
//               const SizedBox(height: 8),
//               ListTile(
//                 leading: CircleAvatar(
//                   radius: 24,
//                   // backgroundImage: (s.logoUrl != null && s.logoUrl!.isNotEmpty)
//                   //     ? NetworkImage(s.logoUrl!)
//                   //     : null,
//                   // child: (s.logoUrl == null)
//                   //     ? const Icon(Icons.image_outlined)
//                   //     : null,
//                 ),
//                 title: const Text('Company Logo'),
//                 subtitle: const Text('Upload or change logo'),
//                 trailing: OutlinedButton.icon(
//                   onPressed: () {
//                     // TODO: implement file picker + API call
//                     Get.snackbar('Logo', 'Logo upload (mock)');
//                   },
//                   icon: const Icon(Icons.upload_file),
//                   label: const Text('Upload'),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Text('Badge Layout', style: AppText.h2),
//               const SizedBox(height: 8),
//               // Wrap(
//               //   spacing: 12,
//               //   children: badgeSizes.map((size) {
//               //     return ChoiceChip(
//               //       label: Text(size),
//               //       // selected: s.badgeSize == size,
//               //       onSelected: (v) {
//               //         if (v) {
//               //           // c.updateSettings(s.copyWith(badgeSize: size));
//               //         }
//               //       },
//               //     );
//               //   }).toList(),
//               // ),
//               const SizedBox(height: 24),
//               Text('Advanced', style: AppText.h2),
//               const SizedBox(height: 8),
//               ListTile(
//                 leading: const Icon(Icons.restore),
//                 title: const Text('Restore Defaults'),
//                 onTap: () {
//                   // final def = SettingsModel(
//                   //   notifySms: true,
//                   //   notifyEmail: true,
//                   //   notifyPush: true,
//                   //   logoUrl: null,
//                   //   badgeSize: 'medium',
//                   // );
//                   // c.updateSettings(def);
//                 },
//               )
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }

// // // ✅ Added copyWith for convenience
// // extension SettingsCopy on SettingsModel {
// //   SettingsModel copyWith({
// //     bool? notifySms,
// //     bool? notifyEmail,
// //     bool? notifyPush,
// //     String? logoUrl,
// //     String? badgeSize,
// //   }) {
// //     return SettingsModel(
// //       notifySms: notifySms ?? this.notifySms,
// //       notifyEmail: notifyEmail ?? this.notifyEmail,
// //       notifyPush: notifyPush ?? this.notifyPush,
// //       logoUrl: logoUrl ?? this.logoUrl,
// //       badgeSize: badgeSize ?? this.badgeSize,
// //     );
// //   }
// // }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/res/styles.dart';
import '../../controllers/settings_controller.dart';

class SystemSettingsPage extends StatelessWidget {
  const SystemSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(SettingsController());

    final badgeSizes = ['small', 'medium', 'large'];

    return Scaffold(
      appBar: AppBar(title: const Text('System Settings')),
      body: Obx(() {
        // ✅ Make sure to wrap only observable data usage
        if (c.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final s = c.settings.value;
        if (s == null) {
          return const Center(child: Text("No settings available"));
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Text('Notifications', style: AppText.h2),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('SMS'),
                value: s.notifySms,
                onChanged: (v) => c.updateSettings(s.copyWith(notifySms: v)),
              ),
              SwitchListTile(
                title: const Text('Email'),
                value: s.notifyEmail,
                onChanged: (v) => c.updateSettings(s.copyWith(notifyEmail: v)),
              ),
              SwitchListTile(
                title: const Text('Push'),
                value: s.notifyPush,
                onChanged: (v) => c.updateSettings(s.copyWith(notifyPush: v)),
              ),
              const SizedBox(height: 16),
              Text('Branding', style: AppText.h2),
              const SizedBox(height: 8),
              ListTile(
                leading: CircleAvatar(
                  radius: 24,
                  backgroundImage: (s.logoUrl != null && s.logoUrl!.isNotEmpty)
                      ? NetworkImage(s.logoUrl!)
                      : null,
                  child: (s.logoUrl == null)
                      ? const Icon(Icons.image_outlined)
                      : null,
                ),
                title: const Text('Company Logo'),
                subtitle: const Text('Upload or change logo'),
                trailing: OutlinedButton.icon(
                  onPressed: () {
                    Get.snackbar('Logo', 'Logo upload (mock)');
                  },
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Upload'),
                ),
              ),
              const SizedBox(height: 16),
              Text('Badge Layout', style: AppText.h2),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                children: badgeSizes.map((size) {
                  return ChoiceChip(
                    label: Text(size),
                    selected: s.badgeSize == size,
                    onSelected: (v) {
                      if (v) c.updateSettings(s.copyWith(badgeSize: size));
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              Text('Advanced', style: AppText.h2),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.restore),
                title: const Text('Restore Defaults'),
                onTap: () {
                  final def = SettingsModel(
                    notifySms: true,
                    notifyEmail: true,
                    notifyPush: true,
                    logoUrl: null,
                    badgeSize: 'medium',
                  );
                  c.updateSettings(def);
                  Get.snackbar('Settings', 'Defaults restored');
                },
              ),
            ],
          ),
        );
      }),
    );
  }
}
