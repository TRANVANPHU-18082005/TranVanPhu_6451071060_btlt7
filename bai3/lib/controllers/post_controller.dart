import 'package:http/http.dart' as http;
import '../data/api_client.dart';

class PostController {
  final ApiClient _apiClient = ApiClient();

  Future<http.Response> submitPost(String title, String body) async {
    // Hardcoding userId = 1 for the demo API
    return await _apiClient.createPost(title, body, 1);
  }
}
