import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: TodoPage()),
);

class Todo {
  final int id;
  final String title;
  bool done;
  Todo(this.id, this.title, {this.done = false});
}

// Curved bottom edge for the header
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size s) {
    return Path()
      ..lineTo(0, s.height - 30)
      ..quadraticBezierTo(s.width / 2, s.height + 10, s.width, s.height - 30)
      ..lineTo(s.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> old) => false;
}

const cardColors = [
  Color(0xFFFFE3E3),
  Color(0xFFFFF0D6),
  Color(0xFFE2F6E9),
  Color(0xFFDCEEFF),
  Color(0xFFEBE3FF),
];

const accentColors = [
  Color(0xFFFF5C7A),
  Color(0xFFFF9F1C),
  Color(0xFF2EC27E),
  Color(0xFF2D9CDB),
  Color(0xFF8E5CF7),
];

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<Todo> todos = [];
  final TextEditingController controller = TextEditingController();
  int nextId = 0;

  int get remaining => todos.where((t) => !t.done).length;
  int get completed => todos.where((t) => t.done).length;

  void addTodo() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    setState(() => todos.insert(0, Todo(nextId++, text)));
    controller.clear();
  }

  void deleteTodo(Todo todo) {
    setState(() => todos.removeWhere((t) => t.id == todo.id));
  }

  @override
