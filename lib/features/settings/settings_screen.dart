import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          _buildSectionHeader(context, 'Preferences'),
          SwitchListTile(
            title: const Text('Dark Mode'),
            secondary: const Icon(LucideIcons.moon),
            value: true,
            onChanged: (v) {},
            activeColor: Theme.of(context).colorScheme.primary,
          ),
          ListTile(
            title: const Text('Language'),
            subtitle: const Text('English (US)'),
            leading: const Icon(LucideIcons.globe),
            trailing: const Icon(LucideIcons.chevronRight),
            onTap: () {},
          ),
          const SizedBox(height: 24),
          
          _buildSectionHeader(context, 'Notifications'),
          SwitchListTile(
            title: const Text('Emergency Alerts'),
            secondary: const Icon(LucideIcons.bellRing),
            value: true,
            onChanged: (v) {},
            activeColor: Theme.of(context).colorScheme.primary,
          ),
          SwitchListTile(
            title: const Text('Location Services'),
            subtitle: const Text('Required for emergency dispatch'),
            secondary: const Icon(LucideIcons.mapPin),
            value: true,
            onChanged: (v) {},
            activeColor: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 48),
          
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(LucideIcons.logOut),
            label: const Text('Sign Out'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
              side: BorderSide(color: Theme.of(context).colorScheme.error),
              minimumSize: const Size(double.infinity, 56),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
