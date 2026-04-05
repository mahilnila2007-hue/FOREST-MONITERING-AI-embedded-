import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../widgets/agri_button.dart';
import '../../widgets/agri_text_field.dart';
import '../../widgets/section_header.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _farmController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final profile = context.read<ProfileProvider>().profile;
    if (profile != null) {
      _nameController.text = profile.name;
      _farmController.text = profile.farmName;
      _phoneController.text = profile.phone;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _farmController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final profileProvider = context.watch<ProfileProvider>();
    final profile = profileProvider.profile;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () => auth.logout(),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SectionHeader(
                title: 'Manage account',
                subtitle: 'Edit profile, change password, and sign out',
              ),
              const SizedBox(height: 16),
              CircleAvatar(
                radius: 44,
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.12),
                child: Text(
                  (profile?.name.isNotEmpty ?? false)
                      ? profile!.name[0].toUpperCase()
                      : 'A',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                profile?.email ?? auth.user?.email ?? '',
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              AgriTextField(
                controller: _nameController,
                label: 'Full name',
                prefixIcon: Icons.person_rounded,
              ),
              const SizedBox(height: 14),
              AgriTextField(
                controller: _farmController,
                label: 'Farm name',
                prefixIcon: Icons.agriculture_rounded,
              ),
              const SizedBox(height: 14),
              AgriTextField(
                controller: _phoneController,
                label: 'Phone number',
                prefixIcon: Icons.phone_rounded,
              ),
              const SizedBox(height: 16),
              AgriButton(
                label: 'Save profile',
                icon: Icons.save_rounded,
                isLoading: profileProvider.isLoading,
                onPressed: () async {
                  final user = auth.user;
                  if (user == null) return;
                  final profile = UserProfile(
                    uid: user.uid,
                    name: _nameController.text.trim().isEmpty
                        ? 'Agri User'
                        : _nameController.text.trim(),
                    email: user.email ?? '',
                    farmName: _farmController.text.trim().isEmpty
                        ? 'Smart Farm'
                        : _farmController.text.trim(),
                    phone: _phoneController.text.trim(),
                  );
                  await context.read<ProfileProvider>().saveProfile(profile);
                },
              ),
              const SizedBox(height: 28),
              const SectionHeader(
                title: 'Change password',
                subtitle: 'Update your sign-in password safely',
              ),
              const SizedBox(height: 12),
              AgriTextField(
                controller: _passwordController,
                label: 'New password',
                obscureText: true,
                prefixIcon: Icons.lock_rounded,
              ),
              const SizedBox(height: 16),
              AgriButton(
                label: 'Change password',
                icon: Icons.password_rounded,
                isLoading: profileProvider.isLoading,
                onPressed: () => context.read<ProfileProvider>().changePassword(
                  _passwordController.text.trim(),
                ),
              ),
              if (profileProvider.statusMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  profileProvider.statusMessage!,
                  style: const TextStyle(color: Colors.green),
                ),
              ],
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: () => auth.logout(),
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
