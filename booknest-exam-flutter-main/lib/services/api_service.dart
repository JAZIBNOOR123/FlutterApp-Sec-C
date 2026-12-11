import 'dart:convert';
import 'package:get/get.dart' hide Response;
import 'package:http/http.dart' as http;
import '../constants/api_endpoints.dart';
import '../controllers/session.dart';
import 'storage_service.dart';

class ApiException implements Exception {
  final String message;
  final int status;
  ApiException(this.message, [this.status = 0]);
  @override
  String toString() => message;
}

class ApiService {
  static Future<Map<String, dynamic>> send(String method, String path,
      {Map<String, dynamic>? body,
      Map<String, String>? query,
      bool auth = true}) async {
    final storage = Get.find<StorageService>();
    final token = storage.token;
    final req = http.Request(method,
        Uri.parse('${ApiEndpoints.base}$path').replace(queryParameters: query));
    req.headers['Content-Type'] = 'application/json';
    if (auth) req.headers['Authorization'] = 'Bearer $token';
    if (body != null) req.body = jsonEncode(body);

    int status;
    Map<String, dynamic> json;
    try {
      final res = await http.Response.fromStream(await req.send())
          .timeout(const Duration(seconds: 20));
      status = res.statusCode;
      json = jsonDecode(res.body);
    } catch (_) {
      throw ApiException('Check your connection and try again.');
    }
    if (status >= 200 && status < 300 && json['success'] == true) {
      return json['data'] ?? <String, dynamic>{};
    }
    if (auth && status == 401 && token == storage.token) await Session.logout();
    throw ApiException(json['message'] ?? 'Something went wrong', status);
  }
}
