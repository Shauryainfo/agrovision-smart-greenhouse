import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/simple_app_provider.dart';
import '../models/simple_models.dart';

/// Example widget demonstrating how to use the app state providers
class StateExampleWidget extends ConsumerWidget {
  const StateExampleWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch multiple providers
    final authState = ref.watch(authProvider);
    final greenhouseState = ref.watch(greenhouseProvider);
    final themeState = ref.watch(themeProvider);
    final notificationState = ref.watch(notificationProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('State Provider Example'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Auth State Section
            _buildSection(
              'Authentication State',
              [
                Text('Is Authenticated: ${authState.isAuthenticated}'),
                Text('Is Loading: ${authState.isLoading}'),
                Text('User: ${authState.user?.name ?? "Not logged in"}'),
                if (authState.error != null)
                  Text('Error: ${authState.error}', style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: authState.isAuthenticated
                      ? () => ref.read(authProvider.notifier).logout()
                      : () => _showLoginDialog(context, ref),
                  child: Text(authState.isAuthenticated ? 'Logout' : 'Login'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Greenhouse State Section
            _buildSection(
              'Greenhouse State',
              [
                Text('Greenhouses Count: ${greenhouseState.greenhouses.length}'),
                Text('Is Loading: ${greenhouseState.isLoading}'),
                if (greenhouseState.error != null)
                  Text('Error: ${greenhouseState.error}', style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => ref.read(greenhouseProvider.notifier).loadGreenhouses(),
                  child: const Text('Load Greenhouses'),
                ),
                if (greenhouseState.greenhouses.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  ...greenhouseState.greenhouses.map((greenhouse) => Card(
                    child: ListTile(
                      title: Text(greenhouse.name),
                      subtitle: Text('${greenhouse.location} - ${greenhouse.status.name}'),
                      trailing: Text('${greenhouse.temperature}°C'),
                      onTap: () => ref.read(greenhouseProvider.notifier).selectGreenhouse(greenhouse),
                    ),
                  )),
                ],
              ],
            ),

            const SizedBox(height: 24),

            // Theme State Section
            _buildSection(
              'Theme State',
              [
                Text('Theme Mode: ${themeState.themeMode.name}'),
                Text('Is Dark Mode: ${themeState.isDarkMode}'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () => ref.read(themeProvider.notifier).setThemeMode(AppThemeMode.light),
                      child: const Text('Light'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => ref.read(themeProvider.notifier).setThemeMode(AppThemeMode.dark),
                      child: const Text('Dark'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => ref.read(themeProvider.notifier).setThemeMode(AppThemeMode.system),
                      child: const Text('System'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Notification State Section
            _buildSection(
              'Notification State',
              [
                Text('Notifications Count: ${notificationState.notifications.length}'),
                Text('Unread Count: ${notificationState.unreadCount}'),
                Text('Push Enabled: ${notificationState.pushNotificationsEnabled}'),
                Text('Email Enabled: ${notificationState.emailNotificationsEnabled}'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () => _addTestNotification(ref),
                      child: const Text('Add Notification'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => ref.read(notificationProvider.notifier).markAllAsRead(),
                      child: const Text('Mark All Read'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => ref.read(notificationProvider.notifier).clearAllNotifications(),
                      child: const Text('Clear All'),
                    ),
                  ],
                ),
                if (notificationState.notifications.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  ...notificationState.notifications.take(3).map((notification) => Card(
                    child: ListTile(
                      title: Text(notification.title),
                      subtitle: Text(notification.message),
                      trailing: Icon(
                        _getNotificationIcon(notification.type),
                        color: _getNotificationColor(notification.type),
                      ),
                      onTap: () => ref.read(notificationProvider.notifier).markAsRead(notification.id),
                    ),
                  )),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  void _showLoginDialog(BuildContext context, WidgetRef ref) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Login'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await ref.read(authProvider.notifier).login(
                emailController.text,
                passwordController.text,
              );
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  void _addTestNotification(WidgetRef ref) {
    final notification = AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Test Notification',
      message: 'This is a test notification from the state provider example.',
      type: NotificationType.info,
      timestamp: DateTime.now(),
    );
    
    ref.read(notificationProvider.notifier).addNotification(notification);
  }

  IconData _getNotificationIcon(NotificationType type) {
    switch (type) {
      case NotificationType.info:
        return Icons.info;
      case NotificationType.warning:
        return Icons.warning;
      case NotificationType.error:
        return Icons.error;
      case NotificationType.success:
        return Icons.check_circle;
      case NotificationType.alert:
        return Icons.notifications;
    }
  }

  Color _getNotificationColor(NotificationType type) {
    switch (type) {
      case NotificationType.info:
        return Colors.blue;
      case NotificationType.warning:
        return Colors.orange;
      case NotificationType.error:
        return Colors.red;
      case NotificationType.success:
        return Colors.green;
      case NotificationType.alert:
        return Colors.purple;
    }
  }
} 