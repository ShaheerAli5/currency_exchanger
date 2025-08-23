import 'dart:convert';

class RatesResponse {
  final String base;
  final DateTime date;
  final Map<String, double> rates;

  RatesResponse({
    required this.base,
    required this.date,
    required this.rates,
  });

  factory RatesResponse.fromJson(Map<String, dynamic> json) {
    final Map<String, double> parsedRates = {};
    final rawRates = json['rates'] as Map<String, dynamic>;
    rawRates.forEach((k, v) {
      parsedRates[k] = v is num ? v.toDouble() : double.tryParse('$v') ?? 0.0;
    });

    final dateStr = (json['date'] ?? '').toString();
    DateTime parsedDate;
    try {
      parsedDate = DateTime.parse(dateStr);
    } catch (_) {
      parsedDate = DateTime.now();
    }

    return RatesResponse(
      base: (json['base'] ?? 'USD').toString(),
      date: parsedDate,
      rates: parsedRates,
    );
  }

  String toCacheJson() => json.encode({
    'base': base,
    'date': date.toIso8601String(),
    'rates': rates,
  });

  factory RatesResponse.fromCacheJson(String s) {
    final map = json.decode(s) as Map<String, dynamic>;
    final cachedRates = <String, double>{};
    (map['rates'] as Map).forEach((k, v) {
      cachedRates['$k'] = (v as num).toDouble();
    });
    return RatesResponse(
      base: map['base'] as String,
      date: DateTime.parse(map['date'] as String),
      rates: cachedRates,
    );
  }
}
