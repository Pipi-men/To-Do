import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_card.dart';
import 'create_page.dart';
import 'edit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Todo> _todos = [
    Todo(
      id: "1",
      title: "Задача 1",
      date: DateTime(2024, 5, 22),
    ),
    Todo(
      id: "2",
      title: "Задача 2",
      date: DateTime(2024, 5, 23),
    ),
    Todo(
      id: "3",
      title: "Задача 3",
      date: DateTime(2024, 5, 25),
    ),
    Todo(
      id: "4",
      title: "Задача 4",
      date: DateTime(2024, 5, 25),
    ),
    Todo(
      id: "5",
      title: "Задача 5",
      date: DateTime(2024, 5, 26),
    ),
  ];

  String? _selectedTodoId;

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedTodoId == id) {
        _selectedTodoId = null;
      } else {
        _selectedTodoId = id;
      }
    });
  }

  Future<void> _navigateAndCreateTodo() async {
    final Todo? newTodo = await Navigator.push<Todo>(
      context,
      MaterialPageRoute(builder: (context) => const CreatePage()),
    );

    if (newTodo != null) {
      setState(() {
        _todos.add(newTodo);
      });
    }
  }

  Future<void> _navigateAndEditTodo(Todo todo) async {
    final Todo? updatedTodo = await Navigator.push<Todo>(
      context,
      MaterialPageRoute(builder: (context) => EditPage(todo: todo)),
    );

    if (updatedTodo != null) {
      setState(() {
        final index = _todos.indexWhere((t) => t.id == todo.id);
        if (index != -1) {
          _todos[index] = updatedTodo;
        }
      });
    }
  }

  void _deleteTodo(Todo todo) {
    setState(() {
      _todos.removeWhere((t) => t.id == todo.id);
      if (_selectedTodoId == todo.id) {
        _selectedTodoId = null;
      }
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Todo deleted",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xFF1C1B1F),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F9),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 20, top: 24, bottom: 16),
              child: Text(
                "Todo list",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C1B1F),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _todos.length,
                itemBuilder: (context, index) {
                  final todo = _todos[index];
                  return TodoCard(
                    todo: todo,
                    isSelected: _selectedTodoId == todo.id,
                    onTap: () => _navigateAndEditTodo(todo),
                    onLongPress: () => _toggleSelection(todo.id),
                    onDelete: () => _deleteTodo(todo),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateAndCreateTodo,
        backgroundColor: const Color(0xFFE8E5F3),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        icon: const Icon(Icons.add, color: Color(0xFF60528B)),
        label: const Text(
          "New todo",
          style: TextStyle(
            color: Color(0xFF60528B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
