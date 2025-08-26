import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_action_card.dart';

class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({super.key});

  @override
  State<TeacherDashboardScreen> createState() => _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Teacher Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return PopupMenuButton<String>(
                icon: const Icon(Icons.account_circle),
                onSelected: (value) async {
                  if (value == 'logout') {
                    await authProvider.logout();
                    if (mounted) {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    }
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'profile',
                    child: Row(
                      children: [
                        const Icon(Icons.school),
                        const SizedBox(width: 8),
                        Text(
                          'Teacher: ${authProvider.currentUser?.name ?? "User"}',
                        ),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout),
                        SizedBox(width: 8),
                        Text('Logout'),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.primary.withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Teacher Portal',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Manage attendance, grades, and student records',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Teacher Statistics
            const Text(
              'My Classes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Total Students',
                    value: '0',
                    icon: Icons.people,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Classes Today',
                    value: '0',
                    icon: Icons.class_,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Pending Grades',
                    value: '0',
                    icon: Icons.grade,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Attendance Due',
                    value: '0',
                    icon: Icons.calendar_today,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Teacher Actions
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                QuickActionCard(
                  title: 'Mark Attendance',
                  icon: Icons.checklist,
                  color: Colors.green,
                  onTap: () {
                    // TODO: Navigate to attendance screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Mark Attendance - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Enter Grades',
                  icon: Icons.grade,
                  color: Colors.blue,
                  onTap: () {
                    // TODO: Navigate to grades screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Enter Grades - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'View Students',
                  icon: Icons.people_alt,
                  color: Colors.orange,
                  onTap: () {
                    // TODO: Navigate to student list screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('View Students - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Class Reports',
                  icon: Icons.assessment,
                  color: Colors.purple,
                  onTap: () {
                    // TODO: Navigate to reports screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Class Reports - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Schedule',
                  icon: Icons.schedule,
                  color: Colors.teal,
                  onTap: () {
                    // TODO: Navigate to schedule screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Schedule - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Messages',
                  icon: Icons.message,
                  color: Colors.indigo,
                  onTap: () {
                    // TODO: Navigate to messages screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Messages - Coming Soon')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
