import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/participant.dart';
import '../models/post.dart';
import '../models/comment.dart';
import '../models/album.dart';
import '../models/photo.dart';
import '../models/todo.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // ================= USERS =================
  static Future<List<Participant>> fetchParticipants() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Participant.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data peserta');
    }
  }

  static Future<Participant> addParticipant(Participant participant) async {
    final response = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode(participant.toJson()),
    );

    if (response.statusCode == 201) {
      return Participant.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal menambah peserta');
    }
  }

  static Future<Participant> updateParticipant(Participant participant) async {
    final response = await http.put(
      Uri.parse('$baseUrl/users/${participant.id}'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode(participant.toJson()),
    );

    if (response.statusCode == 200) {
      return Participant.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memperbarui data peserta');
    }
  }

  static Future<void> deleteParticipant(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/users/$id'),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Gagal menghapus peserta');
    }
  }

  // ================= POSTS =================
  static Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse('$baseUrl/posts'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat Jurnal Perjalanan');
    }
  }

  // ================= COMMENTS =================
  static Future<List<Comment>> fetchComments() async {
    final response = await http.get(Uri.parse('$baseUrl/comments'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Comment.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat Diskusi Rombongan');
    }
  }

  // ================= ALBUMS =================
  static Future<List<Album>> fetchAlbums() async {
    final response = await http.get(Uri.parse('$baseUrl/albums'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Album.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat Album');
    }
  }

  // ================= PHOTOS =================
  static Future<List<Photo>> fetchPhotos() async {
    final response = await http.get(Uri.parse('$baseUrl/photos'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Photo.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat Foto');
    }
  }

  // ================= TODOS =================
  static Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse('$baseUrl/todos'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Todo.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat Checklist Persiapan');
    }
  }
}

