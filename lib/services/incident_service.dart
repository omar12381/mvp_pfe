import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../core/api_config.dart';
import '../core/token_storage.dart';

class IncidentService {
  static Future<int> createIncident({
    required String title,
    required String description,
    Uint8List? imageBytes,
    String? imageName,
  }) async {
    final token = await TokenStorage.getToken();

    if (token == null) {
      return 401; // pas de token
    }

    final request = http.MultipartRequest(
      "POST",
      Uri.parse("${ApiConfig.incidentBaseUrl}/register_incident"),
    );

    request.headers["Authorization"] = "Bearer $token";

    request.fields["title"] = title;
    request.fields["description"] = description;

    if (imageBytes != null) {
      request.files.add(
        http.MultipartFile.fromBytes(
          "image",
          imageBytes,
          filename: imageName ?? "image.jpg",
        ),
      );
    }

    final response = await request.send();
    return response.statusCode;
  }
}
