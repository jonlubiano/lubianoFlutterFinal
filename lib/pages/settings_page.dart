// lib/pages/settings_page.dart

import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Theme Setting (Example using ListTile)
          ListTile(
            leading: const Icon(Icons.color_lens),
            title: const Text('App Theme'),
            subtitle: const Text('Change the primary color'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(height: 0),

          // Notifications Setting (Example using Switch)
          ListTile(
            leading: const Icon(Icons.notifications_active),
            title: const Text('Notifications'),
            subtitle: const Text('Manage reminder alerts'),
            trailing: Switch(
              value: true,
              onChanged: (bool value) {},
            ),
          ),
          const Divider(height: 0),

          // About App Setting
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About TaskFlow'),
            subtitle: const Text('Version 1.0.0'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
