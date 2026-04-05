import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/agri_button.dart';
import '../../widgets/agri_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AgriTextField(
                controller: _nameController,
                label: 'Full name',
                validator: (value) =>
                    Validators.requiredField(value, 'Full name'),
                prefixIcon: Icons.person_rounded,
              ),
              const SizedBox(height: 16),
              AgriTextField(
                controller: _emailController,
                label: 'Email',
                validator: Validators.email,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email_rounded,
              ),
              const SizedBox(height: 16),
              AgriTextField(
                controller: _passwordController,
                label: 'Password',
                validator: Validators.password,
                obscureText: true,
                prefixIcon: Icons.lock_rounded,
              ),
              const SizedBox(height: 20),
              AgriButton(
                label: 'Create account',
                icon: Icons.person_add_rounded,
                isLoading: auth.isLoading,
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  await context.read<AuthProvider>().register(
                    _emailController.text.trim(),
                    _passwordController.text.trim(),
                    name: _nameController.text.trim(),
                  );
                  if (context.mounted &&
                      context.read<AuthProvider>().errorMessage != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          context.read<AuthProvider>().errorMessage!,
                        ),
                      ),
                    );
                    context.read<AuthProvider>().clearError();
                  } else if (context.mounted) {
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
