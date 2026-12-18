import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/profile_provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: context.read<ProfileProvider>().customerName ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveName() async {
    FocusScope.of(context).unfocus();
    await context.read<ProfileProvider>().saveName(_nameController.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved securely')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDark;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          SwitchListTile(
            secondary: Icon(isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
            title: const Text('Dark theme'),
            subtitle: const Text('Saved on the device and restored on launch'),
            value: isDark,
            onChanged: (_) => context.read<ThemeProvider>().toggleTheme(),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text('Customer profile', style: textTheme.titleMedium),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Your name for orders',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              onSubmitted: (_) => _saveName(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: _saveName,
                icon: const Icon(Icons.lock_outline_rounded),
                label: const Text('Save securely'),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.shield_outlined),
            title: Text('Encrypted storage'),
            subtitle: Text('The name is stored in Keychain (iOS) / KeyStore (Android).'),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.link_rounded),
            title: Text('Deep links'),
            subtitle: Text('narxoz://store/product/<id> opens a dessert directly'),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline_rounded),
            title: Text('Sweet Box v1.0.0'),
            subtitle: Text('Mobile Development final project · Narxoz University'),
          ),
        ],
      ),
    );
  }
}