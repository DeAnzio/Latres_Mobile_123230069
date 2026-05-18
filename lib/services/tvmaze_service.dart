import 'dart:convert';

import 'package:http/http.dart' as http;

class TvMazeService {
  static const _baseUrl = 'https://api.tvmaze.com';

  static Future<List<dynamic>> fetchShows() async {
    final response = await http.get(Uri.parse('$_baseUrl/shows'));

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil daftar show');
    }

    return jsonDecode(response.body) as List<dynamic>;
  }

  static Future<Map<String, dynamic>> fetchShowDetail(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/shows/$id'));

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil detail show');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
