import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/comment.dart';
import '../models/post.dart';

class PostService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> fetchPosts() async {
    final uri = Uri.parse('$_baseUrl/posts');
    final response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat pengumuman (Kode: ${response.statusCode})');
    }

    final List<dynamic> decodedList = jsonDecode(response.body) as List<dynamic>;
    return decodedList
        .map((item) => Post.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Comment>> fetchComments(int postId) async {
    final uri = Uri.parse('$_baseUrl/posts/$postId/comments');
    final response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat komentar (Kode: ${response.statusCode})');
    }

    final List<dynamic> decodedList = jsonDecode(response.body) as List<dynamic>;
    return decodedList
        .map((item) => Comment.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Post> createPost(Post post) async {
    final uri = Uri.parse('$_baseUrl/posts');
    final response = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
      },
      body: jsonEncode(post.toJson()),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Gagal mengirim pengumuman (Kode: ${response.statusCode})');
    }

    final Map<String, dynamic> decodedMap =
        jsonDecode(response.body) as Map<String, dynamic>;
    return Post.fromJson(decodedMap);
  }
}