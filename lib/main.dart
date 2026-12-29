import 'package:flutter/material.dart';

import 'models/task.dart';
import 'pages/history_page.dart';
import 'pages/home_page.dart';
import 'pages/settings_page.dart';

void main() => runApp(const WarmupApp());

class WarmupApp extends StatelessWidget {
  const WarmupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Warmup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.pink,
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

/// ໂຄງຫຼັກຂອງແອັບ: ສະຫຼັບ 3 ໜ້າດ້ວຍ NavigationBar.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  // ລາຍການທີ່ສຳເລັດແລ້ວ ແບ່ງປັນລະຫວ່າງໜ້າ.
  final List<Task> _completed = [];

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        onTaskCompleted: (task) => setState(() => _completed.insert(0, task)),
      ),
      HistoryPage(
        completedTasks: _completed,
        onRestore: (task) => setState(() => _completed.remove(task)),
        onClear: () => setState(_completed.clear),
      ),
      const SettingsPage(),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Todo',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'ປະຫວັດ',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'ຕັ້ງຄ່າ',
          ),
        ],
      ),
    );
  }
}
