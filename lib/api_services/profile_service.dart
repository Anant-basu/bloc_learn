import 'dart:convert';
  import 'package:http/http.dart' as http;

class ProfileApiService {

  Future<Map<String, dynamic>> getProfile(int id) async {
    final String baseUrl = "https://dummyjson.com/users/$id";

    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      print(response.statusCode);
      print(response.body);

      throw Exception("Failed to load profile");
    }
  }
}
