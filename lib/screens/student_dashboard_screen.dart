import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_action_card.dart';

class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  String _selectedGrade = '10';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Portal'),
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
                        const Icon(Icons.person),
                        const SizedBox(width: 8),
                        Text(
                          'Student: ${authProvider.currentUser?.name ?? "User"}',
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
                    'Student Portal',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'View your grades, attendance, and academic progress',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Grade Selection
            const Text(
              'Select Grade',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedGrade,
                  isExpanded: true,
                  items: ['10', '11', '12'].map((String grade) {
                    return DropdownMenuItem<String>(
                      value: grade,
                      child: Text('Grade $grade'),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedGrade = newValue!;
                    });
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Student Statistics
            const Text(
              'Academic Overview',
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
                    title: 'GPA',
                    value: '3.8',
                    icon: Icons.grade,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Attendance',
                    value: '95%',
                    icon: Icons.check_circle,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Subjects',
                    value: '6',
                    icon: Icons.book,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Rank',
                    value: '#5',
                    icon: Icons.leaderboard,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Student Actions
            const Text(
              'Quick Access',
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
                  title: 'View Grades',
                  icon: Icons.assessment,
                  color: Colors.green,
                  onTap: () {
                    // TODO: Navigate to grades screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('View Grades - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Attendance',
                  icon: Icons.calendar_today,
                  color: Colors.blue,
                  onTap: () {
                    // TODO: Navigate to attendance screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Attendance - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Schedule',
                  icon: Icons.schedule,
                  color: Colors.orange,
                  onTap: () {
                    // TODO: Navigate to schedule screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Schedule - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Assignments',
                  icon: Icons.assignment,
                  color: Colors.purple,
                  onTap: () {
                    // TODO: Navigate to assignments screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Assignments - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Progress Report',
                  icon: Icons.trending_up,
                  color: Colors.teal,
                  onTap: () {
                    // TODO: Navigate to progress report screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Progress Report - Coming Soon')),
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
            
            const SizedBox(height: 24),
            
            // Recent Grades Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recent Grades',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildGradeItem('Mathematics', 'A', 92),
                    _buildGradeItem('Science', 'A-', 88),
                    _buildGradeItem('English', 'B+', 85),
                    _buildGradeItem('History', 'A', 90),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradeItem(String subject, String grade, int score) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              subject,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: _getGradeColor(grade),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                grade,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              '$score%',
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A':
        return Colors.green;
      case 'A-':
        return Colors.lightGreen;
      case 'B+':
        return Colors.blue;
      case 'B':
        return Colors.blue;
      case 'B-':
        return Colors.orange;
      case 'C+':
        return Colors.orange;
      case 'C':
        return Colors.orange;
      case 'C-':
        return Colors.red;
      case 'D':
        return Colors.red;
      case 'F':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
