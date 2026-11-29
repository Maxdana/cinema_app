import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAdminLogin =
        GoRouterState.of(context).uri.queryParameters['role'] == 'admin';

    return Scaffold(
      appBar: AppBar(
        title: Text(isAdminLogin ? 'Вхід адміністратора' : 'Вхід'),
      ),
      body: Center(
        child: SizedBox(
          width: 280,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isAdminLogin)
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Ваше ім'я",
                    border: OutlineInputBorder(),
                  ),
                ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (isAdminLogin) {
                    appState.login('admin', 'Адміністратор');
                  } else {
                    final name = nameController.text.trim();

                    if (name.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Введіть ваше ім'я")),
                      );
                      return;
                    }

                    appState.login('user', name);
                  }
                },
                child: const Text('Увійти'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
