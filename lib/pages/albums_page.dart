import 'package:flutter/material.dart';
import '../models/album.dart';
import '../services/api_service.dart';
import '../widgets/main_drawer.dart';

class AlbumsPage extends StatefulWidget {
  const AlbumsPage({super.key});

  @override
  State<AlbumsPage> createState() => _AlbumsPageState();
}

class _AlbumsPageState extends State<AlbumsPage> {
  List<Album> albums = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final data = await ApiService.fetchAlbums();
      setState(() {
        albums = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Album Dokumentasi')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : RefreshIndicator(
              color: Colors.orange,
              onRefresh: _fetchData,
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: albums.length,
                itemBuilder: (context, index) {
                  final album = albums[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    color: const Color(0xFF1E1E1E),
                    child: ListTile(
                      leading: const Icon(Icons.photo_album, color: Colors.orange, size: 40),
                      title: Text(album.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      subtitle: Text('Album ID: ${album.id} | User ID: ${album.userId}'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                      onTap: () {
                        // Idealnya bisa navigasi ke PhotosPage dengan memfilter albumId ini
                        Navigator.pushNamed(context, '/photos');
                      },
                    ),
                  );
                },
              ),
            ),
    );
  }
}
