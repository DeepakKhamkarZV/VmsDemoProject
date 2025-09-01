// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../models/officer_dashboard_model.dart';
// import '../services/api_endpoints.dart';

// class VisitorCardScreen extends StatelessWidget {
//   final VisitorNewModel visitor;
//   final VoidCallback onApprove;
//   final VoidCallback onReject;
//   final VoidCallback? onCheckout; // new callback for checkout

//   const VisitorCardScreen({
//     super.key,
//     required this.visitor,
//     required this.onApprove,
//     required this.onReject,
//     this.onCheckout,
//   });

//   @override
//   Widget build(BuildContext context) {
//     debugPrint(
//         'Visitor Image URL: ${ApiEndpoints.imageBaseUrl}${visitor.photo}');

//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🔹 Visitor Image
//             Center(
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(50),
//                 child: CachedNetworkImage(
//                   imageUrl:
//                       '${ApiEndpoints.imageBaseUrl}/${visitor.photo}' ?? "",
//                   width: 100,
//                   height: 100,
//                   fit: BoxFit.cover,
//                   placeholder: (context, url) => Image.asset(
//                     "assets/images/default_user.png",
//                     width: 100,
//                     height: 100,
//                   ),
//                   errorWidget: (context, url, error) => Image.asset(
//                     "assets/images/default_user.png",
//                     width: 100,
//                     height: 100,
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 12),

//             // 🔹 Visitor Info
//             Text(visitor.name,
//                 style:
//                     const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 4),
//             Text("Mobile: ${visitor.mobile}"),
//             Text("Org: ${visitor.organization}"),
//             Text("Purpose: ${visitor.purpose}"),
//             Text("Status: ${visitor.status}",
//                 style: TextStyle(
//                     color: visitor.status == "approved"
//                         ? Colors.green
//                         : visitor.status == "rejected"
//                             ? Colors.red
//                             : Colors.orange)),
//             const SizedBox(height: 8),

//             // 🔹 Actions
//             Row(
//               children: [
//                 if (visitor.status == "pending") ...[
//                   ElevatedButton(
//                     style:
//                         ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                     onPressed: onApprove,
//                     child: const Text(
//                       "Approve",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   ElevatedButton(
//                     style:
//                         ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                     onPressed: onReject,
//                     child: const Text(
//                       "Reject",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ] else if (visitor.status == "approved") ...[
//                   ElevatedButton(
//                     style:
//                         ElevatedButton.styleFrom(backgroundColor: Colors.blue),
//                     onPressed: onCheckout,
//                     child: const Text(
//                       "Check Out",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ]
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/officer_dashboard_model.dart';
import '../services/api_endpoints.dart';

class VisitorCardScreen extends StatelessWidget {
  final VisitorNewModel visitor;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback? onCheckout; // new callback for checkout

  const VisitorCardScreen({
    super.key,
    required this.visitor,
    required this.onApprove,
    required this.onReject,
    this.onCheckout,
  });

  bool get isVip => visitor.visitorType?.toLowerCase() == "vip";

  @override
  Widget build(BuildContext context) {
    debugPrint(
        'Visitor Image URL: ${ApiEndpoints.imageBaseUrl}${visitor.photo}');

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        gradient: isVip
            ? const LinearGradient(
                colors: [Color(0xFFFFD700), Color(0xFFFFA500)], // gold → orange
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: Offset(2, 3),
          ),
        ],
        color: isVip ? null : Colors.white,
      ),
      child: Card(
        color: isVip ? Colors.white.withOpacity(0.9) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 VIP Badge
              if (isVip)
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "⭐ VIP",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              // 🔹 Visitor Image
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: CachedNetworkImage(
                    imageUrl:
                        '${ApiEndpoints.imageBaseUrl}/${visitor.photo}' ?? "",
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Image.asset(
                      "assets/images/default_user.png",
                      width: 100,
                      height: 100,
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      "assets/images/default_user.png",
                      width: 100,
                      height: 100,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 🔹 Visitor Info
              Row(
                children: [
                  Expanded(
                    child: Text(visitor.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isVip ? Colors.deepOrange : Colors.black,
                        )),
                  ),
                  // 🔹 Token Number Display
                  if (visitor.queueNumber != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade600,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        "Token #${visitor.queueNumber}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text("Mobile: ${visitor.mobile}"),
              Text("Org: ${visitor.organization}"),
              Text("Purpose: ${visitor.purpose}"),
              Text("Status: ${visitor.status}",
                  style: TextStyle(
                      color: visitor.status == "approved"
                          ? Colors.green
                          : visitor.status == "rejected"
                              ? Colors.red
                              : Colors.orange)),
              const SizedBox(height: 8),

              // 🔹 Actions
              Row(
                children: [
                  if (visitor.status == "pending") ...[
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green),
                      onPressed: onApprove,
                      child: const Text(
                        "Approve",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: onReject,
                      child: const Text(
                        "Reject",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ] else if (visitor.status == "approved") ...[
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue),
                      onPressed: onCheckout,
                      child: const Text(
                        "Check Out",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ]
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
