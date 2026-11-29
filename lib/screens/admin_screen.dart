import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Адміністрування')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Вхід адміністратора'),
            ElevatedButton(
              onPressed: () => context.go('/movies'),
              child: const Text('До афіші'),
            ),
          ],
        ),
      ),
    );
  }
}
