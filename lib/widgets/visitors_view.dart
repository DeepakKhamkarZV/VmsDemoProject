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
import 'package:cached_network_image/cached_network_image.dart';
import '../models/reception_visitors_model.dart' as reception;
import '../services/api_endpoints.dart';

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
        pageFormat: PdfPageFormat.roll57, // 3" (76mm) standard receipt width
        build: (pw.Context context) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(4),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: [
                // Receipt Header
                pw.Text(
                  "VISITOR MANAGEMENT",
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.center,
                ),

                pw.Text(
                  "Token Receipt",
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.center,
                ),

                pw.Divider(color: PdfColors.black, thickness: 1),
                pw.SizedBox(height: 6),

                // Token Number - Large and prominent
                pw.Text(
                  "TOKEN #${visitor.queueNumber ?? 'N/A'}",
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.center,
                ),

                pw.SizedBox(height: 6),
                pw.Divider(color: PdfColors.black, thickness: 0.5),
                pw.SizedBox(height: 6),

                // Visitor Information - Full width format
                _buildReceiptRow("Name", visitor.name, isBold: true),
                _buildReceiptRow("Mobile", visitor.mobile),
                _buildReceiptRow("Email", visitor.email),
                _buildReceiptRow("Org", visitor.organization),
                _buildReceiptRow("Purpose", visitor.purpose),

                pw.SizedBox(height: 6),
                pw.Divider(color: PdfColors.black, thickness: 0.5),
                pw.SizedBox(height: 6),

                // Status
                pw.Text(
                  "Status: ${visitor.status.toUpperCase()}",
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.center,
                ),

                // Additional information
                if (visitor.checkInTime != null)
                  _buildReceiptRow("Check-in", visitor.checkInTime!),
                if (visitor.queueStatus != null)
                  _buildReceiptRow("Queue", visitor.queueStatus!),

                pw.SizedBox(height: 6),
                pw.Divider(color: PdfColors.black, thickness: 0.5),
                pw.SizedBox(height: 6),

                // Footer
                pw.Text(
                  "Thank you for visiting!",
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
                pw.Text(
                  "Please wait for your turn.",
                  style: pw.TextStyle(
                    fontSize: 8,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.center,
                ),

                pw.SizedBox(height: 6),
                pw.Divider(color: PdfColors.black, thickness: 1),

                // Date and time
                pw.Text(
                  "Generated: ${DateTime.now().toString().substring(0, 19)}",
                  style: pw.TextStyle(
                    fontSize: 7,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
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

  // Helper method to create receipt-style rows
  pw.Widget _buildReceiptRow(String label, String value,
      {bool isBold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 1),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 60,
            child: pw.Text(
              "$label:",
              style: pw.TextStyle(
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.black,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value.isNotEmpty ? value : 'N/A',
              style: pw.TextStyle(
                fontSize: 9,
                fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
                color: PdfColors.black,
              ),
            ),
          ),
        ],
      ),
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
                  backgroundColor: Colors.grey.shade200,
                  child: ClipOval(
                    child: visitor.photo != null
                        ? CachedNetworkImage(
                            imageUrl:
                                '${ApiEndpoints.imageBaseUrl}/${visitor.photo}',
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Image.asset(
                              "assets/images/default_user.png",
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                            ),
                            errorWidget: (context, url, error) => Image.asset(
                              "assets/images/default_user.png",
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Image.asset(
                            "assets/images/default_user.png",
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),
                  ),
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
              _buildDetailRow(
                  Icons.access_time, "Check-in", visitor.checkInTime!),
            if (visitor.queueStatus != null)
              _buildDetailRow(
                  Icons.queue, "Queue Status", visitor.queueStatus!),

            const SizedBox(height: 12),

            // 🎟 Token Card (Only if Approved and has queue number)
            if (visitor.status == "approved" && visitor.queueNumber != null)
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
