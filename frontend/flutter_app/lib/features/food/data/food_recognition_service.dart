
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';

class FoodRecognitionService {
  static const String baseUrl = 'http://127.0.0.1:8000';

  Future<Map<String, dynamic>> identifyFood(XFile image) async {
    final bytes = await image.readAsBytes();

    final extension = image.name.split('.').last.toLowerCase();

    final mimeType = switch (extension) {
      'png' => MediaType('image', 'png'),
      'webp' => MediaType('image', 'webp'),
      _ => MediaType('image', 'jpeg'),
    };

    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/api/ai/identify-food'),
    );

    request.files.add(
      http.MultipartFile.fromBytes(
        'image',
        bytes,
        filename: image.name,
        contentType: mimeType,
      ),
    );

    final streamedResponse = await request.send().timeout(
      const Duration(seconds: 180),
    );

    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode != 200) {
      throw Exception(
        'Food recognition failed: ${response.body}',
      );
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
