import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/rates_response.dart';
import '../services/rates_service.dart';

class ConverterController extends ChangeNotifier {
  final RatesService _service;

  String fromCurrency = 'USD';
  String toCurrency = 'PKR';
  double amount = 1.0;

  RatesResponse? _rates;
  double? result;
  bool loading = false;
  String? error;

  ConverterController({RatesService? service})
      : _service = service ?? RatesService();

  Map<String, double> get rates => _rates?.rates ?? {};
  DateTime? get lastUpdated => _rates?.date;

  Future<void> init() async {
    await loadRates(base: fromCurrency);
  }

  Future<void> loadRates({required String base}) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final latest = await _service.fetchLatest(base: base);
      _rates = latest;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('rates-$base', latest.toCacheJson());
    } catch (e) {
      // Try cached copy
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString('rates-$base');
      if (cached != null) {
        _rates = RatesResponse.fromCacheJson(cached);
        error = 'Using cached rates from '
            '${_rates!.date.toLocal().toString().split(".").first}';
      } else {
        error = 'Failed to load rates: $e';
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void setFrom(String cur) {
    if (fromCurrency == cur) return;
    fromCurrency = cur;
    // Fetch new base rates
    loadRates(base: fromCurrency);
    notifyListeners();
  }

  void setTo(String cur) {
    toCurrency = cur;
    notifyListeners();
  }

  void setAmount(String text) {
    final val = double.tryParse(text.replaceAll(',', '')) ?? 0.0;
    amount = val;
    notifyListeners();
  }

  void swap() {
    final oldFrom = fromCurrency;
    fromCurrency = toCurrency;
    toCurrency = oldFrom;
    loadRates(base: fromCurrency);
    notifyListeners();
  }

  void convert() {
    if (rates.isEmpty) {
      result = null;
      error ??= 'Rates not loaded yet';
      notifyListeners();
      return;
    }
    final rate = rates[toCurrency];
    if (rate == null) {
      result = null;
      error = 'Currency $toCurrency not supported for base $fromCurrency';
      notifyListeners();
      return;
    }
    result = amount * rate;
    notifyListeners();
  }

  @override
  void dispose() {
    _service.close();
    super.dispose();
  }
}
