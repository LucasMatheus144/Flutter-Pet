import 'dart:convert';
import 'package:finalproject/services/tokenStorageService.dart';
import 'package:http/http.dart' as http;
import '../models/login.dart';
import '../models/Register.dart';

class AuthService {
  final String _baseUrl = 'https://petadopt.onrender.com';
  final String url_login = 'https://petadopt.onrender.com/user/login';

  Future<bool> login(LoginRequest request) async {
    final response = await http.post(
      Uri.parse(url_login),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 200) {
      final responseBody = jsonDecode(response.body);
      final token = responseBody['token'];
      if (token != null) {
        await TokenStorageService().saveToken(token);
        return true;
      }
    }
    return false;
  }

  Future<bool> register(Register request) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/user/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
