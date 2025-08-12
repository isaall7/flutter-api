import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:xii_rpl_3/models/album_model.dart';

class AlbumService {
  static const String albumUrl = 'https://jsonplaceholder.typicode.com/albums/';

  static Future<List<AlbumModel>> fetchAlbums() async {
    final responses = await http.get(Uri.parse(albumUrl));

    if (responses.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(responses.body);
      return jsonData.map((item) => AlbumModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load albums');
    }
  }
}