import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_action_card.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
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
                        const Icon(Icons.admin_panel_settings),
                        const SizedBox(width: 8),
                        Text(
                          'Admin: ${authProvider.currentUser?.name ?? "User"}',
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
                    'Admin Control Panel',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Manage users, system settings, and school operations',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // System Statistics
            const Text(
              'System Overview',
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
                    title: 'Total Users',
                    value: '0',
                    icon: Icons.people,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Active Teachers',
                    value: '0',
                    icon: Icons.school,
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
                    title: 'Total Students',
                    value: '0',
                    icon: Icons.person,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'System Status',
                    value: 'Active',
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Admin Actions
            const Text(
              'Administrative Actions',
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
                  title: 'Add User',
                  icon: Icons.person_add,
                  color: Colors.green,
                  onTap: () {
                    // TODO: Navigate to add user screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Add User - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Manage Users',
                  icon: Icons.people_alt,
                  color: Colors.blue,
                  onTap: () {
                    // TODO: Navigate to user management screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Manage Users - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'System Settings',
                  icon: Icons.settings,
                  color: Colors.purple,
                  onTap: () {
                    // TODO: Navigate to system settings screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('System Settings - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Reports',
                  icon: Icons.assessment,
                  color: Colors.red,
                  onTap: () {
                    // TODO: Navigate to reports screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reports - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Backup Data',
                  icon: Icons.backup,
                  color: Colors.teal,
                  onTap: () {
                    // TODO: Navigate to backup screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Backup Data - Coming Soon')),
                    );
                  },
                ),
                QuickActionCard(
                  title: 'Audit Logs',
                  icon: Icons.history,
                  color: Colors.indigo,
                  onTap: () {
                    // TODO: Navigate to audit logs screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Audit Logs - Coming Soon')),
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
