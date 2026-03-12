import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/login/login_request.dart';
import '../model/login/login_response.dart';

class AuthRepository {
  final String baseUrl = "https://dummyjson.com/auth/login";

  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "username": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      return LoginResponseModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Login failed");
    }
  }
}
