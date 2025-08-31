import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_generator/screens/home_screen.dart';
import 'package:resume_generator/providers/resume_provider.dart';
import 'package:resume_generator/utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  runApp(const ResumeGeneratorApp());
}

class ResumeGeneratorApp extends StatelessWidget {
  const ResumeGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ResumeProvider(),
      child: MaterialApp(
        title: 'Resume Generator',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomeScreen(),
      ),
    );
  }
} 