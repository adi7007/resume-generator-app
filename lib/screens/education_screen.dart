import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_generator/providers/resume_provider.dart';
import 'package:resume_generator/models/resume_data.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Education'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showEducationDialog(context),
          ),
        ],
      ),
      body: Consumer<ResumeProvider>(
        builder: (context, provider, child) {
          if (provider.resumeData.education.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No education added yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the + button to add your education',
                    style: TextStyle(
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.resumeData.education.length,
            itemBuilder: (context, index) {
              final education = provider.resumeData.education[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).primaryColor.withAlpha(50),
                    child: Icon(
                      Icons.school,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  title: Text(
                    education.degree,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(education.institution),
                      if (education.year.isNotEmpty) Text(education.year),
                      if (education.gpa.isNotEmpty) Text('GPA: ${education.gpa}'),
                    ],
                  ),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                    onSelected: (value) {
                      if (value == 'edit') {
                        _showEducationDialog(context, education: education, index: index);
                      } else if (value == 'delete') {
                        _showDeleteDialog(context, index);
                      }
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showEducationDialog(BuildContext context, {Education? education, int? index}) {
    final degreeController = TextEditingController(text: education?.degree ?? '');
    final institutionController = TextEditingController(text: education?.institution ?? '');
    final yearController = TextEditingController(text: education?.year ?? '');
    final gpaController = TextEditingController(text: education?.gpa ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(education == null ? 'Add Education' : 'Edit Education'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: degreeController,
                decoration: const InputDecoration(
                  labelText: 'Degree',
                  hintText: 'e.g., Bachelor of Science in Computer Science',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: institutionController,
                decoration: const InputDecoration(
                  labelText: 'Institution',
                  hintText: 'e.g., University of Technology',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: yearController,
                decoration: const InputDecoration(
                  labelText: 'Year',
                  hintText: 'e.g., 2020-2024',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: gpaController,
                decoration: const InputDecoration(
                  labelText: 'GPA (Optional)',
                  hintText: 'e.g., 3.8/4.0',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (degreeController.text.isNotEmpty && institutionController.text.isNotEmpty) {
                final newEducation = Education(
                  degree: degreeController.text,
                  institution: institutionController.text,
                  year: yearController.text,
                  gpa: gpaController.text,
                );

                if (education == null) {
                  context.read<ResumeProvider>().addEducation(newEducation);
                } else {
                  context.read<ResumeProvider>().updateEducation(index!, newEducation);
                }

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(education == null ? 'Education added' : 'Education updated'),
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Education'),
        content: const Text('Are you sure you want to delete this education entry?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ResumeProvider>().removeEducation(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Education deleted')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
} 