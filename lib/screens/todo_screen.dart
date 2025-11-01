import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/todo_input.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Task> _todos = [];
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  void _addTodo(String task) {
    if (task.isNotEmpty) {
      _todos.add(Task(text: task));
      _listKey.currentState?.insertItem(_todos.length - 1);
    }
  }

  void _toggleTaskCompletion(int index) {
    setState(() {
      _todos[index].isCompleted = !_todos[index].isCompleted;
    });
  }

  void _deleteTodo(int index) {
    final removedTask = _todos[index];
    _todos.removeAt(index);
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildTaskItem(removedTask, animation),
      duration: const Duration(milliseconds: 300),
    );
  }

  void _editTodo(int index, String newText) {
    if (newText.isNotEmpty) {
      setState(() {
        _todos[index].text = newText;
      });
    }
  }

  void _showEditDialog(BuildContext context, int index) {
    final TextEditingController controller =
        TextEditingController(text: _todos[index].text);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text('Editar Tarea'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Nueva descripción',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                _editTodo(index, controller.text);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTaskItem(Task task, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: Checkbox(
            value: task.isCompleted,
            onChanged: null, // Deshabilitado en animación
            activeColor: Theme.of(context).primaryColor,
          ),
          title: Text(
            task.text,
            style: TextStyle(
              fontSize: 16,
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
              color: task.isCompleted ? Colors.grey : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          TodoInput(onAdd: _addTodo),
          Expanded(
            child: _todos.isEmpty
                ? const Center(
                    child: Text(
                      '¡No hay tareas aún!',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                : AnimatedList(
                    key: _listKey,
                    initialItemCount: _todos.length,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    itemBuilder: (context, index, animation) {
                      return SizeTransition(
                        sizeFactor: animation,
                        child: Card(
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Checkbox(
                              value: _todos[index].isCompleted,
                              onChanged: (value) => _toggleTaskCompletion(index),
                              activeColor: Theme.of(context).primaryColor,
                            ),
                            title: Text(
                              _todos[index].text,
                              style: TextStyle(
                                fontSize: 16,
                                decoration: _todos[index].isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: _todos[index].isCompleted
                                    ? Colors.grey
                                    : Colors.black87,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 20),
                                  color: Colors.teal,
                                  onPressed: () => _showEditDialog(context, index),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, size: 20),
                                  color: Colors.redAccent,
                                  onPressed: () => _deleteTodo(index),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}