import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_generator/providers/resume_provider.dart';

class TemplateSelectionScreen extends StatelessWidget {
  const TemplateSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Template')),
      body: ListView(
        children: [
          _buildTemplateOption(context, 0, 'Classic Template'),
          _buildTemplateOption(context, 1, 'Modern Template'),
          _buildTemplateOption(context, 2, 'Minimal Template'),
        ],
      ),
    );
  }

  Widget _buildTemplateOption(BuildContext context, int index, String label) {
    final provider = Provider.of<ResumeProvider>(context, listen: false);
    return Card(
      child: ListTile(
        title: Text(label),
        leading: const Icon(Icons.description),
        trailing: provider.selectedTemplate == index
            ? const Icon(Icons.check_circle, color: Colors.green)
            : null,
        onTap: () {
          provider.setTemplate(index);
          Navigator.pop(context);
        },
      ),
    );
  }
}
