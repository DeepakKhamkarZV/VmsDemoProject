// import 'package:flutter/material.dart';
// import '../models/officer_dashboard_model.dart';

// class VisitorViewScreen extends StatelessWidget {
//   final VisitorNewModel visitor;
//   final VoidCallback onApprove;
//   final VoidCallback onReject;
//   final VoidCallback? onCheckout; // new callback for checkout

//   const VisitorViewScreen({
//     super.key,
//     required this.visitor,
//     required this.onApprove,
//     required this.onReject,
//     this.onCheckout,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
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
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/reception_visitors_model.dart' as reception;

class VisitorViewScreen extends StatelessWidget {
  final reception.VisitorModel visitor;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback? onCheckout;

  const VisitorViewScreen({
    super.key,
    required this.visitor,
    required this.onApprove,
    required this.onReject,
    this.onCheckout,
  });

  Future<void> _printToken(BuildContext context) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll57, // small receipt size
        build: (pw.Context context) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(8),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.center,
              children: [
                pw.Text("🎟 VISITOR TOKEN 🎟",
                    style: pw.TextStyle(
                        fontSize: 16, fontWeight: pw.FontWeight.bold)),
                pw.Divider(),
                pw.Text("Token #: ${visitor.queueNumber ?? 'N/A'}",
                    style: pw.TextStyle(
                        fontSize: 18, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 8),
                pw.Text("👤 Name: ${visitor.name}",
                    style: pw.TextStyle(fontSize: 12)),
                pw.Text("📱 Mobile: ${visitor.mobile}",
                    style: pw.TextStyle(fontSize: 12)),
                pw.Text("🏢 Organization: ${visitor.organization}",
                    style: pw.TextStyle(fontSize: 12)),
                pw.Text("🎯 Purpose: ${visitor.purpose}",
                    style: pw.TextStyle(fontSize: 12)),
                pw.Text("📧 Email: ${visitor.email}",
                    style: pw.TextStyle(fontSize: 12)),
                pw.SizedBox(height: 8),
                pw.Text("📌 Status: ${visitor.status.toUpperCase()}",
                    style: pw.TextStyle(
                        color: PdfColors.green,
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold)),
                if (visitor.checkInTime != null)
                  pw.Text("⏰ Check-in: ${visitor.checkInTime}",
                      style: pw.TextStyle(fontSize: 10)),
                if (visitor.queueStatus != null)
                  pw.Text("🔄 Queue Status: ${visitor.queueStatus}",
                      style: pw.TextStyle(fontSize: 10)),
                pw.Divider(),
                pw.Text("✅ Thank you for visiting!",
                    style: pw.TextStyle(fontSize: 10)),
                pw.Text("Please wait for your turn.",
                    style: pw.TextStyle(fontSize: 9)),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 Visitor Header
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: visitor.photo != null
                      ? NetworkImage(visitor.photo!)
                      : const AssetImage("assets/images/default_user.png") as ImageProvider,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(visitor.name,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(
                        visitor.organization,
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
           
              ],
            ),

            const SizedBox(height: 14),

            // ℹ️ Visitor Details
            _buildDetailRow(Icons.phone, "Mobile", visitor.mobile),
            _buildDetailRow(Icons.email, "Email", visitor.email),
            _buildDetailRow(Icons.work, "Purpose", visitor.purpose),
            if (visitor.checkInTime != null)
              _buildDetailRow(Icons.access_time, "Check-in", visitor.checkInTime!),
            if (visitor.queueStatus != null)
              _buildDetailRow(Icons.queue, "Queue Status", visitor.queueStatus!),

            const SizedBox(height: 12),

            // 🎟 Token Card (Only if Approved and has queue number)
            if (visitor.status == "approved" && visitor.queueNumber != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Colors.blue.shade400, Colors.indigo.shade600]),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: const Offset(2, 3))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Token Number",
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12)),
                        Text("${visitor.queueNumber}",
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _printToken(context),
                      icon: const Icon(Icons.print, size: 18),
                      label: const Text("Print Token"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.blue.shade800,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ],
                ),
              ),
 
          
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blueAccent),
          const SizedBox(width: 8),
          Text(
            "$label: ",
            style: const TextStyle(
                fontWeight: FontWeight.w600, color: Colors.black87),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.black87, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
