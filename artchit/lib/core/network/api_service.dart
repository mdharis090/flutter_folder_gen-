import 'dart:convert';
import 'dart:io';


class ApiService {
  final HttpClient _client = HttpClient();

  Future<Map<String, dynamic>> get(String endpoint) async {
   // final uri = Uri.parse('${AppConstants.baseUrl}$endpoint');
    final request = await _client.getUrl(uri);
    request.headers.set('Content-Type', 'application/json');
    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();
    return jsonDecode(body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> post(
      String endpoint, Map<String, dynamic> data) async {
    final uri = Uri.parse('${AppConstants.baseUrl}$endpoint');
    final request = await _client.postUrl(uri);
    request.headers.set('Content-Type', 'application/json');
    request.write(jsonEncode(data));
    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();
    return jsonDecode(body) as Map<String, dynamic>;
  }

  void dispose() => _client.close();
}
