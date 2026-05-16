import 'package:flutter/material.dart';

void main() {
  runApp(const TodoListApp());
}

class TodoListApp extends StatelessWidget {
  const TodoListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Todo List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const TodoListScreen(),
    );
  }
}

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final _taskController = TextEditingController();
  final List<Map<String, Object>> _tasks = [];

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  void _addTask() {
    final taskText = _taskController.text.trim();

    if (taskText.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Task cannot be empty')));
      return;
    }

    setState(() {
      // setState adds the new task and rebuilds the ListView with the latest count.
      _tasks.add({'task': taskText, 'done': false});
      _taskController.clear();
    });

    debugPrint('Current task count: ${_tasks.length}');
  }

  void _toggleTask(int index, bool? value) {
    setState(() {
      // setState updates the selected checkbox state and refreshes the text style.
      _tasks[index]['done'] = value ?? false;
    });

    debugPrint('Current task count: ${_tasks.length}');
  }

  void _clearDoneTasks() {
    setState(() {
      // setState removes completed tasks so the visible list updates immediately.
      _tasks.removeWhere((task) => task['done'] == true);
    });

    debugPrint('Current task count: ${_tasks.length}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todo List'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _taskController,
              decoration: const InputDecoration(
                labelText: 'Enter a task',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _addTask(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _addTask,
                    child: const Text('Add'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clearDoneTasks,
                    child: const Text('Clear Done'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _tasks.isEmpty
                  ? const Center(child: Text('No tasks yet.'))
                  : ListView.builder(
                      itemCount: _tasks.length,
                      itemBuilder: (context, index) {
                        final task = _tasks[index];
                        final isDone = task['done'] == true;

                        return Card(
                          child: CheckboxListTile(
                            value: isDone,
                            onChanged: (value) => _toggleTask(index, value),
                            title: Text(
                              task['task'] as String,
                              style: TextStyle(
                                decoration: isDone
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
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
