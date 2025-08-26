// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/queue_controller.dart';

// class TokenDisplayWidget extends StatelessWidget {
//   final QueueController c = Get.put(QueueController());

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // Current Token
//           AnimatedSwitcher(
//             duration: Duration(milliseconds: 500),
//             transitionBuilder: (child, anim) =>
//                 ScaleTransition(scale: anim, child: child),
//             child: Text(
//               c.currentToken.value != null
//                   ? "Now Serving: ${c.currentToken.value!.id}"
//                   : "No Token in Progress",
//               key: ValueKey(c.currentToken.value?.id),
//               style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
//             ),
//           ),

//           SizedBox(height: 20),

//           // Next Token
//           AnimatedSwitcher(
//             duration: Duration(milliseconds: 500),
//             transitionBuilder: (child, anim) =>
//                 FadeTransition(opacity: anim, child: child),
//             child: Text(
//               c.nextToken.value != null
//                   ? "Next: ${c.nextToken.value!.id}"
//                   : "No Next Token",
//               key: ValueKey(c.nextToken.value?.id),
//               style: TextStyle(fontSize: 28, color: Colors.grey[700]),
//             ),
//           ),

//           SizedBox(height: 20),

//           // Admin Message
//           if (c.adminMessage.value.isNotEmpty)
//             Container(
//               padding: EdgeInsets.all(12),
//               color: Colors.amber[100],
//               child: Text(
//                 c.adminMessage.value,
//                 style: TextStyle(fontSize: 20, color: Colors.black87),
//               ),
//             ),
//         ],
//       );
//     });
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/officer_controller.dart';

class TokenDisplayWidget extends StatelessWidget {
  final OfficerController c = Get.put(OfficerController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final dashboard = c.dashboardData.value;

      if (c.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (dashboard == null) {
        return const Center(child: Text("No dashboard data available"));
      }

      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🔹 Current Token Card
          Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [Colors.blue.shade600, Colors.blue.shade900],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.confirmation_number,
                      size: 40, color: Colors.white),
                  const SizedBox(height: 8),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    transitionBuilder: (child, anim) =>
                        ScaleTransition(scale: anim, child: child),
                    child: Text(
                      dashboard.currentToken != null
                          ? "Now Serving: ${dashboard.currentToken}"
                          : "No Token in Progress",
                      key: ValueKey(dashboard.currentToken),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 Next Token Card
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.next_plan, color: Colors.blue, size: 28),
                  const SizedBox(width: 10),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    transitionBuilder: (child, anim) =>
                        FadeTransition(opacity: anim, child: child),
                    child: Text(
                      dashboard.nextToken != null
                          ? "Next: ${dashboard.nextToken}"
                          : "No Next Token",
                      key: ValueKey(dashboard.nextToken),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[800],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 Optional Admin Message
          if (c.adminMessage.value.isNotEmpty)
            Card(
              color: Colors.amber[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.campaign, color: Colors.black87),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        c.adminMessage.value,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: 20),

          // 🔹 Refresh Button
          // ElevatedButton.icon(
          //   onPressed: () => c.loadDashboard(),
          //   style: ElevatedButton.styleFrom(
          //     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(12),
          //     ),
          //     backgroundColor: Colors.blue.shade600,
          //     elevation: 4,
          //   ),
          //   icon: const Icon(Icons.refresh, size: 22, color: Colors.white),
          //   label: const Text(
          //     "Refresh Tokens",
          //     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          //   ),
          // ),
        ],
      );
    });
  }
}
