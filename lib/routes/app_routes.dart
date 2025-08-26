import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/admin_dashboard_screen.dart';
import '../screens/teacher_dashboard_screen.dart';
import '../screens/student_dashboard_screen.dart';
import '../screens/student_list_screen.dart';
import '../screens/add_student_screen.dart';
import '../screens/student_detail_screen.dart';
import '../screens/attendance_screen.dart';
import '../screens/grades_screen.dart';
import '../screens/reports_screen.dart';
import '../screens/settings_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String adminDashboard = '/admin-dashboard';
  static const String teacherDashboard = '/teacher-dashboard';
  static const String studentDashboard = '/student-dashboard';
  static const String studentList = '/students';
  static const String addStudent = '/add-student';
  static const String studentDetail = '/student-detail';
  static const String attendance = '/attendance';
  static const String grades = '/grades';
  static const String reports = '/reports';
  static const String settings = '/settings';

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
        
      case adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
        
      case teacherDashboard:
        return MaterialPageRoute(builder: (_) => const TeacherDashboardScreen());
        
      case studentDashboard:
        return MaterialPageRoute(builder: (_) => const StudentDashboardScreen());

      case studentList:
        return MaterialPageRoute(builder: (_) => const StudentListScreen());

      case addStudent:
        return MaterialPageRoute(builder: (_) => const AddStudentScreen());

      case studentDetail:
        final args = routeSettings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => StudentDetailScreen(studentId: args['studentId']),
        );

      case attendance:
        final args = routeSettings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => AttendanceScreen(
            studentId: args?['studentId'],
            date: args?['date'],
          ),
        );

      case grades:
        final args = routeSettings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) =>
              GradesScreen(studentId: args?['studentId'], term: args?['term']),
        );

      case reports:
        return MaterialPageRoute(builder: (_) => const ReportsScreen());

      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${routeSettings.name}'),
            ),
          ),
        );
    }
  }
}
