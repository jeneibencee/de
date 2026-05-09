import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../theme/design_tokens.dart';
import 'login_screen.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      final success = await ref.read(authProvider.notifier).register(
            _usernameController.text,
            _emailController.text,
            _passwordController.text,
          );
      if (success && mounted) {
        Navigator.pop(context); // Go back
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ref.read(authProvider).error ?? 'Sikertelen regisztráció')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Regisztráció')),
      body: Padding(
        padding: const EdgeInsets.all(AppTokens.spacingM),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'Felhasználónév', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Kötelező mező' : null,
              ),
              const SizedBox(height: AppTokens.spacingM),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return 'Érvényes email cím szükséges';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTokens.spacingM),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Jelszó', border: OutlineInputBorder()),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Minimum 6 karakter szükséges';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTokens.spacingL),
              ElevatedButton(
                onPressed: authState.isLoading ? null : _register,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(AppTokens.spacingM),
                  backgroundColor: AppTokens.primaryBlue,
                  foregroundColor: Colors.white,
                ),
                child: authState.isLoading
                    ? const Center(child: CircularProgressIndicator(color: Colors.white))
                    : const Text('Regisztráció', style: TextStyle(fontSize: 16)),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                  );
                },
                child: const Text('Már van fiókod? Jelentkezz be!'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
