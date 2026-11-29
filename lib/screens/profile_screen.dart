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
                Text(
                  appState.isAdmin
                      ? 'Адміністратор'
                      : appState.isLoggedIn
                      ? 'Користувач'
                      : 'Гість',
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
