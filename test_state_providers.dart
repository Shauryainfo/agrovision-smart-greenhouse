// Simple test to verify state providers work
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'lib/core/providers/simple_app_provider.dart';
import 'lib/shared/models/simple_models.dart';

void main() {
  runApp(
    ProviderScope(
      child: TestApp(),
    ),
  );
}

class TestApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'State Provider Test',
      home: TestScreen(),
    );
  }
}

class TestScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final greenhouseState = ref.watch(greenhouseProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('State Provider Test')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Auth State: ${authState.isAuthenticated}'),
            Text('Greenhouses: ${greenhouseState.greenhouses.length}'),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(authProvider.notifier).login('admin@greenhouse.com', 'admin123'),
              child: Text('Test Login'),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => ref.read(greenhouseProvider.notifier).loadGreenhouses(),
              child: Text('Load Greenhouses'),
            ),
          ],
        ),
      ),
    );
  }
} 