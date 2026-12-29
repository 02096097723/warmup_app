import 'package:flutter/material.dart';

/// ໜ້າຕັ້ງຄ່າ: ການຕັ້ງຄ່າງ່າຍໆ ແລະ ຂໍ້ມູນກ່ຽວກັບແອັບ.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _darkMode = false;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ຕັ້ງຄ່າ')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('ໂໝດມືດ'),
            value: _darkMode,
            onChanged: (value) => setState(() => _darkMode = value),
          ),
          SwitchListTile(
            title: const Text('ແຈ້ງເຕືອນ'),
            value: _notifications,
            onChanged: (value) => setState(() => _notifications = value),
          ),
          const Divider(height: 32),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('ກ່ຽວກັບແອັບ'),
            subtitle: const Text('Flutter Warmup 1.0.0'),
          ),
          const ListTile(
            leading: Icon(Icons.code),
            title: Text('ສ້າງດ້ວຍ Flutter + Material 3'),
          ),
        ],
      ),
    );
  }
}
