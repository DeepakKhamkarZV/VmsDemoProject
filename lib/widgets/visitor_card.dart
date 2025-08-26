// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class VisitorCard extends StatelessWidget {
//   final String name;
//   final String token;
//   final String photoUrl;
//   final VoidCallback onTap;
//   final VoidCallback onLongPress;
//   final List<Widget>? quickActions;

//   const VisitorCard({
//     super.key,
//     required this.name,
//     required this.token,
//     required this.photoUrl,
//     required this.onTap,
//     required this.onLongPress,
//     this.quickActions,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       onLongPress: onLongPress,
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         elevation: 4,
//         margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//         child: ListTile(
//           leading: CircleAvatar(
//             radius: 28,
//             backgroundImage: NetworkImage(photoUrl),
//           ),
//           title: Text(name,
//               style:
//                   const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//           subtitle: Text("token".tr + ": $token"),
//           trailing: quickActions != null
//               ? Wrap(
//                   spacing: 6,
//                   children: quickActions!,
//                 )
//               : null,
//         ),
//       ),
//     );
//   }
// }
