import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_generator/providers/resume_provider.dart';
import 'package:resume_generator/models/resume_data.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skills'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showSkillDialog(context),
          ),
        ],
      ),
      body: Consumer<ResumeProvider>(
        builder: (context, provider, child) {
          if (provider.resumeData.skills.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.psychology,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No skills added yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the + button to add your skills',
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
            itemCount: provider.resumeData.skills.length,
            itemBuilder: (context, index) {
              final skill = provider.resumeData.skills[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    // ignore: deprecated_member_use
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    child: Icon(
                      Icons.psychology,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  title: Text(
                    skill.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: skill.level / 100,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).primaryColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('${skill.level}%'),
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
                        _showSkillDialog(context, skill: skill, index: index);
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

  void _showSkillDialog(BuildContext context, {Skill? skill, int? index}) {
    final nameController = TextEditingController(text: skill?.name ?? '');
    double skillLevel = skill?.level.toDouble() ?? 50.0;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(skill == null ? 'Add Skill' : 'Edit Skill'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Skill Name',
                  hintText: 'e.g., Flutter, JavaScript, Project Management',
                ),
              ),
              const SizedBox(height: 24),
              Text('Skill Level: ${skillLevel.toInt()}%'),
              const SizedBox(height: 8),
              Slider(
                value: skillLevel,
                min: 0,
                max: 100,
                divisions: 10,
                label: '${skillLevel.toInt()}%',
                onChanged: (value) {
                  setState(() {
                    skillLevel = value;
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  final newSkill = Skill(
                    name: nameController.text,
                    level: skillLevel.toInt(),
                  );

                  if (skill == null) {
                    context.read<ResumeProvider>().addSkill(newSkill);
                  } else {
                    context.read<ResumeProvider>().updateSkill(index!, newSkill);
                  }

                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(skill == null ? 'Skill added' : 'Skill updated'),
                    ),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Skill'),
        content: const Text('Are you sure you want to delete this skill?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ResumeProvider>().removeSkill(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Skill deleted')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
} 