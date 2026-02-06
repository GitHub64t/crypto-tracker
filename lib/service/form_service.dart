import 'dart:convert';
import 'package:http/http.dart' as http;

class FormService {
  static const String _formUrl =
      "https://getform.io/f/awnqrkpb"; 

  static Future<bool> submitForm({
    required String name,
    required String email,
    required String message,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(_formUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "message": message,
        }),
      );
      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");
      if (response.statusCode == 200 || response.statusCode == 302) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("Error submitting form: $e");
      return false;
    }
  }
}
