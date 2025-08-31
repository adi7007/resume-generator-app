# Resume Generator - Flutter Application

A modern, customizable text resume generator built with Flutter. This application allows users to create professional resumes with a beautiful and intuitive interface.

## Features

### 📝 **Comprehensive Resume Sections**
- **Personal Information**: Name, email, phone, address, and professional summary
- **Education**: Add multiple educational backgrounds with degrees, institutions, years, and GPA
- **Work Experience**: Detailed job history with titles, companies, durations, and descriptions
- **Skills**: Add skills with proficiency levels (0-100%)
- **Projects**: Showcase projects with descriptions, technologies used, and links

### 🎨 **Modern UI/UX**
- Clean and intuitive Material Design 3 interface
- Dark and light theme support
- Responsive design for different screen sizes
- Beautiful cards and animations

### 💾 **Data Persistence**
- Automatic saving of all resume data
- Local storage using SharedPreferences
- No internet connection required

### 📱 **Cross-Platform**
- Works on Android and iOS
- Consistent experience across platforms

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or Physical Device

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd resume_generator
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── resume_data.dart     # Data models for resume sections
├── providers/
│   └── resume_provider.dart # State management using Provider
├── screens/
│   ├── home_screen.dart     # Main navigation screen
│   ├── personal_info_screen.dart
│   ├── education_screen.dart
│   ├── experience_screen.dart
│   ├── skills_screen.dart
│   ├── projects_screen.dart
│   └── preview_screen.dart  # Resume preview
└── utils/
    └── theme.dart           # App theme configuration
```

## Usage Guide

### 1. **Getting Started**
- Launch the app and you'll see the home screen with different sections
- Start by adding your personal information

### 2. **Adding Personal Information**
- Tap on "Personal Information" card
- Fill in your name, email, phone, address, and professional summary
- Tap "Save" to store the information

### 3. **Adding Education**
- Tap on "Education" card
- Tap the "+" button to add new education
- Fill in degree, institution, year, and GPA (optional)
- Save to add to your resume

### 4. **Adding Work Experience**
- Tap on "Experience" card
- Tap the "+" button to add new experience
- Fill in job title, company, duration, and description
- Save to add to your resume

### 5. **Adding Skills**
- Tap on "Skills" card
- Tap the "+" button to add new skill
- Enter skill name and adjust proficiency level using the slider
- Save to add to your resume

### 6. **Adding Projects**
- Tap on "Projects" card
- Tap the "+" button to add new project
- Fill in project name, description, technologies used, and link (optional)
- Save to add to your resume

### 7. **Previewing Your Resume**
- Tap "Preview Resume" button from the home screen
- View your complete resume in a professional format
- All sections will be displayed based on the information you've added

## Features in Detail

### **Data Management**
- All data is automatically saved locally
- No account creation required
- Data persists between app sessions
- Clear all data option available

### **User Interface**
- Intuitive navigation between sections
- Form validation for required fields
- Visual feedback for user actions
- Empty state indicators when no data is added

### **Resume Preview**
- Professional layout for all resume sections
- Clean typography and spacing
- Responsive design for different content lengths
- Color-coded sections for easy reading

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.5          # State management
  shared_preferences: ^2.2.0 # Local data storage
  path_provider: ^2.1.1      # File system access
  permission_handler: ^10.4.3 # Permissions
  flutter_pdfview: ^1.3.2    # PDF viewing
  pdf: ^3.10.4              # PDF generation
  printing: ^5.11.0         # PDF printing
  image_picker: ^1.0.4      # Image selection
  intl: ^0.18.1             # Internationalization
```

## Future Enhancements

### **Planned Features**
- [ ] PDF export functionality
- [ ] Multiple resume templates
- [ ] Resume sharing via email/social media
- [ ] Cloud backup and sync
- [ ] Resume analytics and suggestions
- [ ] ATS-friendly formatting
- [ ] Multiple language support

### **Technical Improvements**
- [ ] Unit and widget tests
- [ ] Performance optimization
- [ ] Accessibility improvements
- [ ] Offline-first architecture
- [ ] CI/CD pipeline

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

If you encounter any issues or have questions:
- Create an issue in the repository
- Check the documentation
- Contact the development team

---

**Built with ❤️ using Flutter** 