import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/digital_id.dart';

class ApiService {
  ApiService({required this.baseUrl});

  final String baseUrl;

  Future<DigitalId> registerCitizen({
    required String name,
    required String nrc,
    required String dateOfBirth,
    required File portrait,
    required File nrcFront,
    required File nrcBack,
  }) async {
    final uri = Uri.parse('$baseUrl/api/citizens/register');
    final request = http.MultipartRequest('POST', uri)
      ..fields['name'] = name
      ..fields['nrc'] = nrc
      ..fields['dateOfBirth'] = dateOfBirth
      ..files.add(await http.MultipartFile.fromPath('portrait', portrait.path))
      ..files.add(await http.MultipartFile.fromPath('nrcFront', nrcFront.path))
      ..files.add(await http.MultipartFile.fromPath('nrcBack', nrcBack.path));

    final streamedResponse = await request.send();
    final body = await streamedResponse.stream.bytesToString();
    final data = jsonDecode(body) as Map<String, dynamic>;

    if (streamedResponse.statusCode >= 400) {
      throw Exception(data['message'] ?? 'Registration failed');
    }

    return DigitalId.fromJson(data['digitalId'] as Map<String, dynamic>);
  }
}
