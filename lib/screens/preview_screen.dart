import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_generator/providers/resume_provider.dart';
import 'package:resume_generator/models/resume_data.dart';
import 'package:printing/printing.dart';
import 'package:resume_generator/utils/pdf_generator.dart';



class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Preview'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () async {
              final provider = Provider.of<ResumeProvider>(context, listen: false);
              final pdfBytes = await generateResumePdf(data: provider.resumeData);
 
              await Printing.sharePdf(
                bytes: pdfBytes,
                filename: 'my_resume.pdf',
                );
                },
          ),
        ],
      ),
      body: Consumer<ResumeProvider>(
        builder: (context, provider, child) {
          final resumeData = provider.resumeData;
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(resumeData),
                const SizedBox(height: 24),
                if (resumeData.summary.isNotEmpty) ...[
                  _buildSection('Professional Summary', [
                    Text(resumeData.summary),
                  ]),
                  const SizedBox(height: 24),
                ],
                if (resumeData.experience.isNotEmpty) ...[
                  _buildSection('Work Experience', [
                    ...resumeData.experience.map((exp) => _buildExperienceItem(exp)),
                  ]),
                  const SizedBox(height: 24),
                ],
                if (resumeData.education.isNotEmpty) ...[
                  _buildSection('Education', [
                    ...resumeData.education.map((edu) => _buildEducationItem(edu)),
                  ]),
                  const SizedBox(height: 24),
                ],
                if (resumeData.skills.isNotEmpty) ...[
                  _buildSection('Skills', [
                    _buildSkillsGrid(resumeData.skills),
                  ]),
                  const SizedBox(height: 24),
                ],
                if (resumeData.projects.isNotEmpty) ...[
                  _buildSection('Projects', [
                    ...resumeData.projects.map((project) => _buildProjectItem(project)),
                  ]),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(ResumeData resumeData) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              resumeData.fullName.isNotEmpty ? resumeData.fullName : 'Your Name',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            if (resumeData.email.isNotEmpty)
              _buildContactItem(Icons.email, resumeData.email),
            if (resumeData.phone.isNotEmpty)
              _buildContactItem(Icons.phone, resumeData.phone),
            if (resumeData.address.isNotEmpty)
              _buildContactItem(Icons.location_on, resumeData.address),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const Divider(),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildExperienceItem(Experience experience) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    experience.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (experience.duration.isNotEmpty)
                  Text(
                    experience.duration,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              experience.company,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            if (experience.description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                experience.description,
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEducationItem(Education education) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    education.degree,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (education.year.isNotEmpty)
                  Text(
                    education.year,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              education.institution,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            if (education.gpa.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                'GPA: ${education.gpa}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsGrid(List<Skill> skills) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: skills.map((skill) {
        return Chip(
          label: Text(skill.name),
          backgroundColor: Colors.blue.withAlpha(50),
          labelStyle: const TextStyle(color: Colors.blue),
        );
      }).toList(),
    );
  }

  Widget _buildProjectItem(Project project) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              project.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (project.description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                project.description,
                style: const TextStyle(fontSize: 14),
              ),
            ],
            if (project.technologies.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Technologies: ${project.technologies}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
            if (project.link.isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.link, size: 12, color: Colors.blue),

                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      project.link,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.blue,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
} 