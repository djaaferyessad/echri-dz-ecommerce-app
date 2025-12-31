import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthService {

  final String serverurl = "https://protandrously-rubiginous-baylee.ngrok-free.dev/api/auth";
  final storage = FlutterSecureStorage();
  // register
  Future<String?> register({
    String? firstName,
    String? lastName,
    String? username,
    String? email,
    String? password,
    String? phoneNumber,
  }) async {
    try {
      print("email : ${email}");
      print("firstname :${firstName}");
      print("firstname :${lastName}");
      print("firstname :${username}");
      print("firstname :${phoneNumber}");
      print("password : ${password}");

      final respond = await http.post(
        Uri.parse("$serverurl/register"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "username": username,
          "email": email,
          "password": password,
          "first_name": firstName,
          "last_name": lastName,
          "phone_number": phoneNumber,
        }),
      );
      if (respond.statusCode == 201) {
        return "User Added Successfully";
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  // login
  Future<String?> login({
    required String? email,
    required String? password,
  }) async {
    try {
      final respond = await http.post(
        Uri.parse("$serverurl/login"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );
      if (respond.statusCode == 200) {
        dynamic json = jsonDecode(respond.body);
        final String token = json['token'];
        await writeToken(token: token);
        return 'ok';
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  // verifiy token
  Future<bool> verifiyToken() async {
    final token = await readToken();
    if (token != null) {
      final respond = await http.get(
        Uri.parse("$serverurl/me"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      if (respond.statusCode == 200) {
        print("token is right");
        return true;
      } else {
        print("token is wrong ");
        return false;
      }
    }
    return false;
  }

  // write token
  Future<void> writeToken({required String token}) async {
    await storage.write(key: 'user_token', value: token);
  }

  // wread token
  Future<String?> readToken() async {
    final resault = await storage.read(key: 'user_token');
    print('token is : $resault');
    return resault;
  }

  // delete token
  Future<void> deleteToken() async {
    await storage.delete(key: 'user_token');
  }
}
