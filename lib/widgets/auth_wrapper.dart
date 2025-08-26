import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/login_screen.dart';
import '../screens/admin_dashboard_screen.dart';
import '../screens/teacher_dashboard_screen.dart';
import '../screens/student_dashboard_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

    @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        // Debug logging
        print('AuthWrapper - isLoading: ${authProvider.isLoading}');
        print('AuthWrapper - isAuthenticated: ${authProvider.isAuthenticated}');
        print('AuthWrapper - currentUser: ${authProvider.currentUser?.name}');
 
        // Show loading indicator while checking authentication
        if (authProvider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
 
        // Check if user is authenticated and has a valid user object
        if (authProvider.isAuthenticated && authProvider.currentUser != null) {
          print(
            'AuthWrapper - Routing to dashboard for role: ${authProvider.currentUser!.role}',
          );
          // Route to appropriate dashboard based on user role
          switch (authProvider.currentUser!.role) {
            case 'admin':
              return const AdminDashboardScreen();
            case 'teacher':
              return const TeacherDashboardScreen();
            case 'student':
              return const StudentDashboardScreen();
            default:
              print('AuthWrapper - Unknown role, showing login');
              return const LoginScreen();
          }
        }
 
        // Default: Always show login screen
        print('AuthWrapper - Showing login screen (default)');
        return const LoginScreen();
      },
    );
  }
}
