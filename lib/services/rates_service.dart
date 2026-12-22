import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

// Downloads today's exchange rates for the Iraqi dinar.
class RatesService {
  static const String _url = 'https://open.er-api.com/v6/latest/IQD';

  // Returns how much 1 IQD is in USD, EUR, TRY and GBP.
  Future<Map<String, double>> fetchRates() async {
    final response = await http.get(Uri.parse(_url));
    if (response.statusCode != 200) {
      throw Exception('Server error ${response.statusCode}');
    }
    final Map<String, dynamic> data = jsonDecode(response.body);
    // Exercise: print the date of the rates in the Debug Console.
    debugPrint('Rates date: ${data['time_last_update_utc']}');
    final Map<String, dynamic> rates = data['rates'];
    return {
      'USD': (rates['USD'] as num).toDouble(),
      'EUR': (rates['EUR'] as num).toDouble(),
      'TRY': (rates['TRY'] as num).toDouble(),
      'GBP': (rates['GBP'] as num).toDouble(),
    };
  }
}