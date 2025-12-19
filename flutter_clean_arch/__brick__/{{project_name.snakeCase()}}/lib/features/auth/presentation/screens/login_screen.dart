import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:{{project_name.snakeCase()}}/features/auth/presentation/controllers/auth_controller.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: authState.isLoading
            ? const CircularProgressIndicator()
            : FilledButton(
                onPressed: () {
                  ref
                      .read(authControllerProvider.notifier)
                      .login('test@example.com', 'password');
                },
                child: const Text('Login (Mock)'),
              ),
      ),
    );
  }
}
