import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../utils/api_exception.dart';

class ApiService {

  Future<dynamic> get(
    String path, {
    Map<String, String>? queryParameters,
  }) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$path').replace(
      queryParameters: queryParameters,
    );
    try {
      final response = await http
          .get(uri, headers: ApiConstants.headers)
          .timeout(ApiConstants.requestTimeout);
      if (response.statusCode != 200) {
        throw ApiException(
          'The server returned an error (${response.statusCode}).',
          statusCode: response.statusCode,
        );
      }
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on TimeoutException {
      throw const ApiException('The request timed out. Please try again.');
    } on SocketException {
      throw const ApiException('No internet connection. Please try again.');
    } on http.ClientException {
      throw const ApiException('Could not connect to the server.');
    } on FormatException {
      throw const ApiException('The server returned invalid data.');
    }
  }

}
