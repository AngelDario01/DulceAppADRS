import 'dart:convert';
import 'package:http/http.dart' as http;

class RecipeService {
  final String baseUrl = "https://www.themealdb.com/api/json/v1/1/search.php";

  Future<List<dynamic>> buscarRecetas(String query) async {
    final url = Uri.parse("$baseUrl?s=$query");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return data["meals"] ?? []; // lista de recetas
    } else {
      throw Exception("Error al cargar recetas");
    }
  }
}
