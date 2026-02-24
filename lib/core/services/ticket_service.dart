import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../database/database_provider.dart';
import '../database/database.dart';

class TicketService {
  final _database = DatabaseProvider().database;

  Future<void> printTicket(WeighbridgeTransaction transaction) async {
    // 1. Fetch Company Settings and Ticket Config
    final companySettings = await _database.settingsDao.getCompanySettings();
    final ticketConfig = await _database.settingsDao.getTicketConfiguration();

    final companyName = companySettings?.companyName ?? "WEIGHBRIDGE COMPANY";
    final companyAddress = companySettings?.address ?? "";
    final ticketTitle = ticketConfig?.headerText ?? "WEIGHMENT SLIP";
    final footerText = ticketConfig?.footerText ?? "Computer Generated Ticket";

    // 2. Define PDF
    final pdf = pw.Document();

    // 3. Add Page
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Center(
                child: pw.Column(
                  children: [
                    pw.Text(
                      companyName,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      companyAddress,
                      style: const pw.TextStyle(fontSize: 12),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      ticketTitle,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 16,
                        decoration: pw.TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 24),

              // Ticket Metadata Row
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    "Ticket No: ${transaction.ticketNumber}",
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  pw.Text(
                    "Date: ${DateFormat('dd-MMM-yyyy HH:mm').format(transaction.ticketDate)}",
                    style: const pw.TextStyle(fontSize: 12),
                  ),
                ],
              ),
              pw.Divider(),

              // Main Content
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Left Column: Details
                  pw.Expanded(
                    flex: 3,
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        _buildLabelValue(
                          "Vehicle No",
                          transaction.vehicleNumber,
                        ),
                        _buildLabelValue("Material", transaction.materialName),
                        _buildLabelValue(
                          "Party",
                          transaction.partyName ??
                              transaction.companyName ??
                              "-",
                        ),
                        _buildLabelValue("Driver", transaction.driverName),
                        pw.SizedBox(height: 8),
                        _buildLabelValue("Remarks", transaction.remarks),
                      ],
                    ),
                  ),
                  pw.SizedBox(width: 20),

                  // Right Column: Weights
                  pw.Expanded(
                    flex: 2,
                    child: pw.Container(
                      padding: const pw.EdgeInsets.all(12),
                      decoration: pw.BoxDecoration(border: pw.Border.all()),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          _buildWeightRow(
                            "Gross Wt",
                            transaction.grossWeight,
                            "Kg",
                          ),
                          pw.SizedBox(height: 4),
                          _buildWeightRow(
                            "Tare Wt",
                            transaction.tareWeight,
                            "Kg",
                          ),
                          pw.Divider(),
                          _buildWeightRow(
                            "Net Wt",
                            transaction.netWeight,
                            "Kg",
                            isBold: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 40),

              // Signatures
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    children: [
                      pw.Container(
                        width: 100,
                        height: 1,
                        color: PdfColors.black,
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        "Operator",
                        style: const pw.TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                  pw.Column(
                    children: [
                      pw.Container(
                        width: 100,
                        height: 1,
                        color: PdfColors.black,
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        "Driver / Party",
                        style: const pw.TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),

              pw.Spacer(),
              pw.Text(
                footerText,
                style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey),
              ),
            ],
          );
        },
      ),
    );

    // 4. Print
    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: 'Ticket-${transaction.ticketNumber}',
    );
  }

  pw.Widget _buildLabelValue(String label, String? value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 80,
            child: pw.Text(
              "$label:",
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value ?? "-",
              style: const pw.TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildWeightRow(
    String label,
    double? value,
    String unit, {
    bool isBold = false,
  }) {
    final style = isBold
        ? pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14)
        : const pw.TextStyle(fontSize: 12);
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(label, style: style),
        pw.Text("${value?.toStringAsFixed(0) ?? '0'} $unit", style: style),
      ],
    );
  }
}
