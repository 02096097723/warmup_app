import 'package:flutter/material.dart';

import '../models/task.dart';

/// ໜ້າປະຫວັດ: ສະແດງລາຍການທີ່ສຳເລັດແລ້ວ ພ້ອມປຸ່ມກູ້ຄືນ/ລຶບ.
class HistoryPage extends StatelessWidget {
  const HistoryPage({
    super.key,
    required this.completedTasks,
    required this.onRestore,
    required this.onClear,
  });

  final List<Task> completedTasks;
  final ValueChanged<Task> onRestore;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ປະຫວັດ'),
        actions: [
          if (completedTasks.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'ລ້າງປະຫວັດ',
              onPressed: onClear,
            ),
        ],
      ),
      body: completedTasks.isEmpty
          ? const Center(child: Text('ຍັງບໍ່ມີລາຍການທີ່ສຳເລັດ'))
          : ListView.builder(
              itemCount: completedTasks.length,
              itemBuilder: (context, i) {
                final task = completedTasks[i];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.pink),
                    title: Text(task.title),
                    trailing: IconButton(
                      icon: const Icon(Icons.undo),
                      tooltip: 'ກູ້ນຄືນ',
                      onPressed: () => onRestore(task),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
