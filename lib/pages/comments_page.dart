import 'package:flutter/material.dart';
import '../models/comment.dart';
import '../services/api_service.dart';
import '../widgets/main_drawer.dart';

class CommentsPage extends StatefulWidget {
  const CommentsPage({super.key});

  @override
  State<CommentsPage> createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  List<Comment> comments = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final data = await ApiService.fetchComments();
      setState(() {
        comments = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Diskusi Rombongan')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : RefreshIndicator(
              color: Colors.orange,
              onRefresh: _fetchData,
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: comments.length,
                itemBuilder: (context, index) {
                  final comment = comments[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    color: const Color(0xFF1E1E1E),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFF333333),
                        child: Icon(Icons.person, color: Colors.grey),
                      ),
                      title: Text(comment.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(comment.email, style: const TextStyle(color: Colors.orangeAccent, fontSize: 12)),
                          const SizedBox(height: 5),
                          Text(comment.body),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
