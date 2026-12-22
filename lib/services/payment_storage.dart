import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/payment.dart';

// Saves and loads the payment list on the phone.
class PaymentStorage {
  static const String _key = 'payments';

  Future<List<Payment>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_key);
    if (text == null) {
      return [...samplePayments]; // first start: sample data
    }
    final List<dynamic> data = jsonDecode(text);
    return [for (final item in data) Payment.fromMap(item)];
  }

  Future<void> save(List<Payment> payments) async {
    final prefs = await SharedPreferences.getInstance();
    final data = [for (final e in payments) e.toMap()];
    await prefs.setString(_key, jsonEncode(data));
  }
}