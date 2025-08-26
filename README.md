# Student Management System

A comprehensive Flutter application for managing students, attendance, and grades in educational institutions.

## Features

### 🎓 Student Management
- Add, view, edit, and delete student records
- Comprehensive student profiles with personal and academic information
- Parent/guardian contact details
- Student search functionality
- Student statistics and analytics

### 📊 Attendance Tracking
- Mark daily attendance for students
- Track attendance status (Present, Absent, Late, Excused)
- View attendance history and reports
- Bulk attendance management

### 📈 Grade Management
- Record and manage student grades by subject and term
- Calculate GPA and subject averages
- Grade history tracking
- Performance analytics

### 📋 Reports & Analytics
- Student statistics dashboard
- Attendance reports
- Grade performance reports
- Export functionality (coming soon)

## Technology Stack

- **Framework**: Flutter 3.9.0+
- **State Management**: Provider
- **Database**: SQLite (sqflite)
- **UI**: Material Design 3
- **Dependencies**:
  - http: ^1.1.0
  - shared_preferences: ^2.2.2
  - intl: ^0.19.0
  - sqflite: ^2.3.0
  - path: ^1.8.3
  - image_picker: ^1.0.4
  - file_picker: ^6.1.1

## Getting Started

### Prerequisites
- Flutter SDK 3.9.0 or higher
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd school_management_system
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

## Project Structure

```
lib/
├── models/           # Data models
│   ├── student.dart
│   ├── attendance.dart
│   └── grade.dart
├── providers/        # State management
│   ├── student_provider.dart
│   ├── attendance_provider.dart
│   └── grade_provider.dart
├── screens/          # UI screens
│   ├── dashboard_screen.dart
│   ├── student_list_screen.dart
│   ├── add_student_screen.dart
│   ├── student_detail_screen.dart
│   ├── attendance_screen.dart
│   ├── grades_screen.dart
│   ├── reports_screen.dart
│   └── settings_screen.dart
├── services/         # Business logic
│   └── database_service.dart
├── widgets/          # Reusable UI components
│   ├── stat_card.dart
│   ├── quick_action_card.dart
│   └── student_list_tile.dart
├── routes/           # Navigation
│   └── app_routes.dart
├── utils/            # Utility functions
└── main.dart         # App entry point
```

## Database Schema

### Students Table
- id (Primary Key)
- student_id (Unique)
- first_name, last_name
- email, phone
- date_of_birth, gender
- address
- grade, section
- parent_name, parent_phone, parent_email
- profile_image
- enrollment_date
- is_active
- created_at, updated_at

### Attendance Table
- id (Primary Key)
- student_id (Foreign Key)
- date
- status (present/absent/late/excused)
- remarks
- created_at, updated_at

### Grades Table
- id (Primary Key)
- student_id (Foreign Key)
- subject
- term
- score
- grade
- remarks
- created_at, updated_at

## Usage

### Adding a Student
1. Navigate to the dashboard
2. Tap "Add Student" or use the quick action
3. Fill in all required information
4. Save the student record

### Managing Attendance
1. Go to the Attendance screen
2. Select a date and class
3. Mark attendance for each student
4. Save attendance records

### Recording Grades
1. Navigate to the Grades screen
2. Select a student and term
3. Enter grades for each subject
4. Save grade records

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the repository or contact the development team.

## Roadmap

- [ ] Advanced attendance features
- [ ] Grade calculation improvements
- [ ] Report generation and export
- [ ] Multi-language support
- [ ] Cloud synchronization
- [ ] Mobile app deployment
- [ ] Web version
- [ ] API integration
- [ ] Advanced analytics
- [ ] User authentication and roles
