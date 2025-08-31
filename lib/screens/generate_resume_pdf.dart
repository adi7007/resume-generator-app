import 'dart:typed_data';
import 'package:pdf/widgets.dart' as pw;

Future<Uint8List> generateResumePdf({
  required String fullName,
  required String email,
  required String phone,
  required String address,
  required String education,
  required String experience,
  required String skills,
}) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Padding(
          padding: const pw.EdgeInsets.all(24),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Resume', style: pw.TextStyle(fontSize: 32, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 24),
              pw.Text('Name: $fullName'),
              pw.Text('Email: $email'),
              pw.Text('Phone: $phone'),
              pw.Text('Address: $address'),
              pw.SizedBox(height: 16),
              pw.Text('Education:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.Text(education),
              pw.SizedBox(height: 8),
              pw.Text('Experience:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.Text(experience),
              pw.SizedBox(height: 8),
              pw.Text('Skills:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.Text(skills),
            ],
          ),
        );
      },
    ),
  );

  return pdf.save();
}
