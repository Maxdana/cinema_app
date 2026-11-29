import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.person, size: 64),
                const SizedBox(height: 16),
                Text(
                  appState.isLoggedIn ? appState.name : 'Гість',
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 16),
                if (appState.isLoggedIn)
                  ElevatedButton(
                    onPressed: () => appState.logout(),
                    child: const Text('Вийти'),
                  )
                else
                  ElevatedButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Увійти'),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
