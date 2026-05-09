import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/app_section_header.dart';
import '../theme/design_tokens.dart';
import '../providers/auth_provider.dart';
import 'admin_routes_screen.dart';
import 'login_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Beállítások',
              subtitle: 'Alkalmazás testreszabása és információk',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingM),
                children: [
                  _buildSettingsTile(
                    context,
                    icon: Icons.dark_mode_outlined,
                    title: 'Sötét mód',
                    subtitle: 'Rendszer alapértelmezett',
                    trailing: Switch(
                      value: Theme.of(context).brightness == Brightness.dark,
                      onChanged: (val) {},
                    ),
                  ),
                  _buildSettingsTile(
                    context,
                    icon: Icons.language_outlined,
                    title: 'Nyelv',
                    subtitle: 'Magyar',
                    onTap: () {},
                  ),
                  _buildSettingsTile(
                    context,
                    icon: Icons.notifications_none_outlined,
                    title: 'Értesítések',
                    subtitle: 'Forgalmi változások és hírek',
                    onTap: () {},
                  ),
                  if (user != null && user.role == 'admin')
                    _buildSettingsTile(
                      context,
                      icon: Icons.admin_panel_settings_outlined,
                      title: 'Adminisztráció',
                      subtitle: 'Járatok szerkesztése (Diszpécser)',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminRoutesScreen()),
                        );
                      },
                    ),
                  const Divider(),
                  if (user == null)
                    _buildSettingsTile(
                      context,
                      icon: Icons.login,
                      title: 'Bejelentkezés',
                      subtitle: 'Fiókhoz való hozzáférés',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      },
                    )
                  else
                    _buildSettingsTile(
                      context,
                      icon: Icons.logout,
                      title: 'Kijelentkezés',
                      subtitle: 'Bejelentkezve mint ${user.username}',
                      onTap: () {
                        ref.read(authProvider.notifier).logout();
                      },
                    ),
                  const Divider(),
                  _buildSettingsTile(
                    context,
                    icon: Icons.info_outline,
                    title: 'Névjegy',
                    subtitle: 'SzeMenet v1.0.0',
                    onTap: () {},
                  ),
                  _buildSettingsTile(
                    context,
                    icon: Icons.security_outlined,
                    title: 'Adatvédelem',
                    onTap: () {},
                  ),
                  const SizedBox(height: AppTokens.spacingXL),
                  Center(
                    child: Text(
                      'Készült: Programrendszerek fejlesztése gyakorlat @ 2026',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Colors.grey.shade500,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Semantics(
      label: '$title beállítás',
      button: onTap != null,
      child: ListTile(
        leading: Icon(icon, color: AppTokens.primaryBlue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_right) : null),
        onTap: onTap,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
