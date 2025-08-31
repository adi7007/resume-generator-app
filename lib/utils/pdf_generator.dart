import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:resume_generator/models/resume_data.dart';
import 'dart:typed_data';

Future<Uint8List> generateResumePdf({required ResumeData data}) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.MultiPage(
      margin: const pw.EdgeInsets.all(24),
      build: (pw.Context context) => [
        _buildHeader(data),
        if (data.summary.isNotEmpty)
          _buildSection('Professional Summary', [pw.Text(data.summary)]),
        if (data.experience.isNotEmpty)
          _buildSection('Work Experience', data.experience.map(_buildExperienceItem).toList()),
        if (data.education.isNotEmpty)
          _buildSection('Education', data.education.map(_buildEducationItem).toList()),
        if (data.skills.isNotEmpty)
          _buildSection('Skills', [_buildSkills(data.skills)]),
        if (data.projects.isNotEmpty)
          _buildSection('Projects', data.projects.map(_buildProjectItem).toList()),
      ],
    ),
  );

  return pdf.save();
}

// ===== Components =====

pw.Widget _buildHeader(ResumeData data) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(data.fullName, style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 8),
      if (data.email.isNotEmpty) pw.Text('Email: ${data.email}'),
      if (data.phone.isNotEmpty) pw.Text('Phone: ${data.phone}'),
      if (data.address.isNotEmpty) pw.Text('Address: ${data.address}'),
      pw.Divider(),
    ],
  );
}

pw.Widget _buildSection(String title, List<pw.Widget> children) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.SizedBox(height: 16),
      pw.Text(title, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 8),
      ...children,
    ],
  );
}

pw.Widget _buildExperienceItem(Experience exp) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('${exp.title} – ${exp.company}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        pw.Text(exp.duration, style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
        if (exp.description.isNotEmpty) pw.Text(exp.description),
      ],
    ),
  );
}

pw.Widget _buildEducationItem(Education edu) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('${edu.degree}, ${edu.institution}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        if (edu.year.isNotEmpty) pw.Text('Year: ${edu.year}'),
        if (edu.gpa.isNotEmpty) pw.Text('GPA: ${edu.gpa}'),
      ],
    ),
  );
}

pw.Widget _buildSkills(List<Skill> skills) {
  return pw.Wrap(
    spacing: 8,
    runSpacing: 4,
    children: skills
        .map((skill) => pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: pw.BoxDecoration(
                color: PdfColors.blue100,
                borderRadius: pw.BorderRadius.circular(4),
              ),
              child: pw.Text(skill.name, style: const pw.TextStyle(color: PdfColors.blue800)),
            ))
        .toList(),
  );
}

pw.Widget _buildProjectItem(Project project) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(project.name, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        if (project.description.isNotEmpty) pw.Text(project.description),
        if (project.technologies.isNotEmpty) pw.Text('Tech: ${project.technologies}'),
        if (project.link.isNotEmpty)
          pw.Text(
            'Link: ${project.link}',
            style: const pw.TextStyle(color: PdfColors.blue),
          ),
      ],
    ),
  );
}
