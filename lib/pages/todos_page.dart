import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/api_service.dart';
import '../widgets/main_drawer.dart';

class TodosPage extends StatefulWidget {
  const TodosPage({super.key});

  @override
  State<TodosPage> createState() => _TodosPageState();
}

class _TodosPageState extends State<TodosPage> {
  List<Todo> todos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final data = await ApiService.fetchTodos();
      setState(() {
        todos = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checklist Persiapan')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : RefreshIndicator(
              color: Colors.orange,
              onRefresh: _fetchData,
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  final todo = todos[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: const Color(0xFF1E1E1E),
                    child: CheckboxListTile(
                      activeColor: Colors.orange,
                      title: Text(
                        todo.title,
                        style: TextStyle(
                          decoration: todo.completed ? TextDecoration.lineThrough : null,
                          color: todo.completed ? Colors.grey : Colors.white,
                        ),
                      ),
                      value: todo.completed,
                      onChanged: (bool? value) {
                        setState(() {
                          // Karena ini mock, kita ubah state lokal saja agar terlihat interaktif
                          todos[index] = Todo(
                            id: todo.id,
                            userId: todo.userId,
                            title: todo.title,
                            completed: value ?? false,
                          );
                        });
                      },
                    ),
                  );
                },
              ),
            ),
    );
  }
}
