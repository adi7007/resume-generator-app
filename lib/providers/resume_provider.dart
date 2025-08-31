import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:resume_generator/models/resume_data.dart';

class ResumeProvider extends ChangeNotifier {
  ResumeData _resumeData = ResumeData();
  bool _isLoading = false;

  ResumeData get resumeData => _resumeData;
  bool get isLoading => _isLoading;

  get selectedTemplate => null;

  void updatePersonalInfo({
    String? fullName,
    String? email,
    String? phone,
    String? address,
    String? summary,
  }) {
    if (fullName != null) _resumeData.fullName = fullName;
    if (email != null) _resumeData.email = email;
    if (phone != null) _resumeData.phone = phone;
    if (address != null) _resumeData.address = address;
    if (summary != null) _resumeData.summary = summary;
    notifyListeners();
    _saveData();
  }

  void addEducation(Education education) {
    _resumeData.education.add(education);
    notifyListeners();
    _saveData();
  }

  void updateEducation(int index, Education education) {
    if (index >= 0 && index < _resumeData.education.length) {
      _resumeData.education[index] = education;
      notifyListeners();
      _saveData();
    }
  }

  void removeEducation(int index) {
    if (index >= 0 && index < _resumeData.education.length) {
      _resumeData.education.removeAt(index);
      notifyListeners();
      _saveData();
    }
  }

  void addExperience(Experience experience) {
    _resumeData.experience.add(experience);
    notifyListeners();
    _saveData();
  }

  void updateExperience(int index, Experience experience) {
    if (index >= 0 && index < _resumeData.experience.length) {
      _resumeData.experience[index] = experience;
      notifyListeners();
      _saveData();
    }
  }

  void removeExperience(int index) {
    if (index >= 0 && index < _resumeData.experience.length) {
      _resumeData.experience.removeAt(index);
      notifyListeners();
      _saveData();
    }
  }

  void addSkill(Skill skill) {
    _resumeData.skills.add(skill);
    notifyListeners();
    _saveData();
  }

  void updateSkill(int index, Skill skill) {
    if (index >= 0 && index < _resumeData.skills.length) {
      _resumeData.skills[index] = skill;
      notifyListeners();
      _saveData();
    }
  }

  void removeSkill(int index) {
    if (index >= 0 && index < _resumeData.skills.length) {
      _resumeData.skills.removeAt(index);
      notifyListeners();
      _saveData();
    }
  }

  void addProject(Project project) {
    _resumeData.projects.add(project);
    notifyListeners();
    _saveData();
  }

  void updateProject(int index, Project project) {
    if (index >= 0 && index < _resumeData.projects.length) {
      _resumeData.projects[index] = project;
      notifyListeners();
      _saveData();
    }
  }

  void removeProject(int index) {
    if (index >= 0 && index < _resumeData.projects.length) {
      _resumeData.projects.removeAt(index);
      notifyListeners();
      _saveData();
    }
  }

  void updateProfileImage(String imagePath) {
    _resumeData.profileImage = imagePath;
    notifyListeners();
    _saveData();
  }

  void updateTemplate(String template) {
    _resumeData.template = template;
    notifyListeners();
    _saveData();
  }

  void clearResume() {
    _resumeData = ResumeData();
    notifyListeners();
    _saveData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getString('resume_data');
      if (data != null) {
        final json = jsonDecode(data);
        _resumeData = ResumeData.fromJson(json);
      }
    } catch (e) {
      debugPrint('Error loading resume data: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = jsonEncode(_resumeData.toJson());
      await prefs.setString('resume_data', data);
    } catch (e) {
      debugPrint('Error saving resume data: $e');
    }
  }

  void setTemplate(int index) {}
} 