import 'package:flutter/material.dart';

class TodoInput extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();
  final void Function(String) onAdd;

  TodoInput({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0), // Más espacio
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Escribe una tarea...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
          ),
          const SizedBox(width: 8), // Espacio entre campo y botón
          FloatingActionButton(
            onPressed: () {
              onAdd(_controller.text);
              _controller.clear();
            },
            backgroundColor: Theme.of(context).primaryColor,
            mini: true,
            child: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
