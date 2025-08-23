import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/rates_response.dart';

class RatesService {
  final http.Client _client;
  RatesService({http.Client? client}) : _client = client ?? http.Client();

  Future<RatesResponse> fetchLatest({required String base}) async {
    final uri = Uri.parse('https://api.exchangerate.host/latest?base=$base');
    final res = await _client.get(uri, headers: {'Accept': 'application/json'});

    if (res.statusCode == 200) {
      final map = json.decode(res.body) as Map<String, dynamic>;

      // If API says success = false OR rates missing, fallback to USD
      if (map['success'] == false || map['rates'] == null) {
        if (base != 'USD') {
          // fallback to USD
          return fetchLatest(base: 'USD');
        }
        throw Exception("API returned error: ${map['error'] ?? 'unknown'}");
      }

      return RatesResponse.fromJson(map);
    }

    throw Exception('HTTP ${res.statusCode}: ${res.reasonPhrase}');
  }

  void close() => _client.close();
}
