import "dart:convert";
import 'package:http/http.dart' as http;

class GamesService {
  final apiUrl = "https://www.freetogame.com/api/games";
  Future<List<dynamic>> fetchGames() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load TV shows');
    }
  }

  Future<List<dynamic>> fetchTvShowDetails(int id) async {
    final response = await http.get(Uri.parse('$apiUrl?id=$id'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load TV show details');
    }
  }
}
