import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAdminLogin =
        GoRouterState.of(context).uri.queryParameters['role'] == 'admin';

    return Scaffold(
      appBar: AppBar(
        title: Text(isAdminLogin ? 'Вхід адміністратора' : 'Вхід'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            appState.login(isAdminLogin ? 'admin' : 'user');
          },
          child: const Text('Увійти'),
        ),
      ),
    );
  }
}
