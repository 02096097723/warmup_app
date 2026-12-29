import 'package:flutter/material.dart';

import '../models/task.dart';

/// ໜ້າຫຼັກ: ລາຍການ Todo (ເພີ່ມ, ໝາຍສຳເລັດ, ລຶບ).
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onTaskCompleted});

  /// ເອີ້ນເມື່ອມີລາຍການຖືກໝາຍວ່າສຳເລັດ ເພື່ອສົ່ງໄປໜ້າປະຫວັດ.
  final ValueChanged<Task> onTaskCompleted;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  // ລາຍການເລີ່ມຕົ້ນ (ຍັງບໍ່ສຳເລັດ).
  final List<Task> _tasks = [
    Task(title: 'ທວນ Flutter UI'),
    Task(title: 'ທົດສອບເຊື່ອມ API'),
  ];

  void _addItem() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _tasks.insert(0, Task(title: text));
      _controller.clear();
    });
  }

  void _toggleDone(int index) {
    final task = _tasks[index];
    setState(() => _tasks.removeAt(index));
    if (!task.isDone) {
      // ສົ່ງໄປໜ້າປະຫວັດເມື່ອໝາຍວ່າສຳເລັດ.
      widget.onTaskCompleted(task.copyWith(isDone: true));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Warmup')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'ເພີ່ມລາຍການ...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _addItem, child: const Text('ເພີ່ມ')),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _tasks.isEmpty
                  ? const Center(child: Text('ບໍ່ມີລາຍການ'))
                  : ListView.builder(
                      itemCount: _tasks.length,
                      itemBuilder: (context, i) {
                        final task = _tasks[i];
                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: task.isDone,
                              onChanged: (_) => _toggleDone(i),
                            ),
                            title: Text(task.title),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () =>
                                  setState(() => _tasks.removeAt(i)),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
