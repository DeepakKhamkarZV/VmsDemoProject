import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vms_new/models/visitor.dart';
import '../models/visitor_model.dart';
import '../services/token_service.dart';

// typedef OnAccept = Future<void> Function(Token token, String message);
// typedef OnReject = Future<void> Function(Token token, String reason);
// typedef OnCheckout = Future<void> Function(Token token);

// class VisitorCardWidget extends StatelessWidget {
//   final Token token;
//   final OnAccept onAccept;
//   final OnReject onReject;
//   final OnCheckout onCheckout;

//   const VisitorCardWidget({
//     Key? key,
//     required this.token,
//     required this.onAccept,
//     required this.onReject,
//     required this.onCheckout,
//   }) : super(key: key);

//   Color _categoryColor(String cat) {
//     switch (cat.toLowerCase()) {
//       case 'vip':
//         return Colors.amber.shade700;
//       case 'vendor':
//         return Colors.green.shade600;
//       default:
//         return Colors.blue.shade600;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final visitor = token.visitor;
//     final isInProgress = token.status == 'inProgress';

//     return Card(
//       elevation: 3,
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Row(
//           children: [
//             // Photo thumbnail
//             ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: visitor.photoPath.isNotEmpty
//                   ? Image.file(
//                       File(visitor.photoPath),
//                       width: 84,
//                       height: 84,
//                       fit: BoxFit.cover,
//                     )
//                   : Container(
//                       width: 84,
//                       height: 84,
//                       color: Colors.grey[200],
//                       child: const Icon(Icons.person,
//                           size: 44, color: Colors.grey),
//                     ),
//             ),

//             const SizedBox(width: 12),

//             // Info
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Name + token
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(visitor.name,
//                             style: const TextStyle(
//                                 fontSize: 18, fontWeight: FontWeight.bold)),
//                       ),
//                       const SizedBox(width: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 6),
//                         decoration: BoxDecoration(
//                           color: Colors.black87,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(
//                           '#${token.id}',
//                           style: const TextStyle(
//                               color: Colors.white, fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                   Text(visitor.mobile, style: const TextStyle(fontSize: 14)),
//                   const SizedBox(height: 6),
//                   Text(
//                     visitor.reason,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(color: Colors.black87),
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: _categoryColor(visitor.category),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(visitor.category,
//                             style: const TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold)),
//                       ),
//                       const Spacer(),
//                       Text(
//                         token.status.toUpperCase(),
//                         style: TextStyle(
//                           color: token.status == 'inProgress'
//                               ? Colors.orange
//                               : Colors.grey[700],
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(width: 8),

//             // Actions
//             Column(
//               children: [
//                 ElevatedButton(
//                   onPressed: isInProgress
//                       ? null
//                       : () => _showAcceptDialog(context).then((msg) {
//                             if (msg != null &&
//                                 msg is String &&
//                                 msg.isNotEmpty) {
//                               onAccept(token, msg);
//                             }
//                           }),
//                   child: const Text('Accept'),
//                 ),
//                 const SizedBox(height: 8),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.redAccent),
//                   onPressed: isInProgress
//                       ? null
//                       : () => _showRejectDialog(context).then((reason) {
//                             if (reason != null &&
//                                 reason is String &&
//                                 reason.isNotEmpty) {
//                               onReject(token, reason);
//                             }
//                           }),
//                   child: const Text('Reject'),
//                 ),
//                 const SizedBox(height: 8),
//                 if (isInProgress)
//                   ElevatedButton(
//                     style:
//                         ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                     onPressed: () => onCheckout(token),
//                     child: const Text('Mark Checkout'),
//                   ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }

//   Future<String?> _showAcceptDialog(BuildContext context) {
//     final TextEditingController ctrl =
//         TextEditingController(text: "Please proceed to the reception.");
//     return Get.defaultDialog<String?>(
//       title: 'Accept Visitor',
//       content: Column(
//         children: [
//           const Text("Send a message to the visitor:"),
//           const SizedBox(height: 8),
//           TextField(
//             controller: ctrl,
//             maxLines: 3,
//             decoration: const InputDecoration(border: OutlineInputBorder()),
//           ),
//         ],
//       ),
//       textConfirm: 'Send',
//       textCancel: 'Cancel',
//       onConfirm: () {
//         final txt = ctrl.text.trim();
//         Get.back(result: txt);
//       },
//       onCancel: () => Get.back(result: null),
//     );
//   }

//   Future<String?> _showRejectDialog(BuildContext context) {
//     final TextEditingController ctrl = TextEditingController();
//     return Get.defaultDialog<String?>(
//       title: 'Reject Visitor',
//       content: Column(
//         children: [
//           const Text("Reason for rejection:"),
//           const SizedBox(height: 8),
//           TextField(
//             controller: ctrl,
//             maxLines: 3,
//             decoration: const InputDecoration(border: OutlineInputBorder()),
//           ),
//         ],
//       ),
//       textConfirm: 'Reject',
//       textCancel: 'Cancel',
//       onConfirm: () {
//         final txt = ctrl.text.trim();
//         Get.back(result: txt);
//       },
//       onCancel: () => Get.back(result: null),
//     );
//   }
// }

class VisitorCardScreen extends StatelessWidget {
  final VisitorDataModel visitor;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const VisitorCardScreen({
    super.key,
    required this.visitor,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(visitor.name,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Mobile: ${visitor.mobile}"),
            if (visitor.organization != null)
              Text("Org: ${visitor.organization}"),
            if (visitor.purpose != null) Text("Purpose: ${visitor.purpose}"),
            if (visitor.officer != null)
              Text("Meeting With: ${visitor.officer!.name}"),
            const SizedBox(height: 10),
            Row(
              children: [
                ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: onApprove,
                  child: const Text("Approve"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: onReject,
                  child: const Text("Reject"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
