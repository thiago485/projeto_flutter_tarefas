import 'package:flutter/material.dart';

class Task {
  String title;
  bool done;

  Task({required this.title, this.done = false});
}

class TaskPage extends StatefulWidget {
  final DateTime date;

  const TaskPage({super.key, required this.date});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final List<Task> tasks = [];

  void addTask() {
    TextEditingController taskController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Nova Tarefa"),
        content: TextField(
          controller: taskController,
          decoration: const InputDecoration(
            hintText: "Digite a tarefa...",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              if (taskController.text.isNotEmpty) {
                setState(() {
                  tasks.add(Task(title: taskController.text, done: false));
                  sortTasks();
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Adicionar"),
          ),
        ],
      ),
    );
  }

  void sortTasks() {
    tasks.sort((a, b) {
      if (a.done == b.done) {
        return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      }
      return a.done ? 1 : -1; // pendentes primeiro
    });
  }

  void removeTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  void toggleDone(int index) {
    setState(() {
      tasks[index].done = !tasks[index].done;
      sortTasks();
    });
  }

  String formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tarefas - ${formatDate(widget.date)}"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purpleAccent,
        foregroundColor: Colors.black,
        onPressed: addTask,
        child: const Icon(Icons.add),
      ),
      body: tasks.isEmpty
          ? const Center(
        child: Text(
          "Nenhuma tarefa adicionada!",
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: IconButton(
                icon: Icon(
                  tasks[index].done ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: tasks[index].done ? Colors.greenAccent : Colors.purpleAccent,
                ),
                onPressed: () => toggleDone(index),
              ),
              title: Text(
                tasks[index].title,
                style: TextStyle(
                  decoration: tasks[index].done ? TextDecoration.lineThrough : null,
                  color: tasks[index].done ? Colors.grey : Colors.white,
                  fontSize: 18,
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () => removeTask(index),
              ),
            ),
          );
        },
      ),
    );
  }
}