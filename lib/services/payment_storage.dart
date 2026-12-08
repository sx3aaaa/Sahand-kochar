import 'dart:convert';
import '../models/payment.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentStorage{
  static const String _key = 'Payment';
  Future<List<Payment>> load() async{
    final prefs =  await SharedPreferences.getInstance();
    final text = prefs.getString(_key);
    if(text == null) {
      return[
        ...samplePayments
      ];
    }

    final List <dynamic> data = jsonDecode(text);
    return [
      for(final item in data)
        Payment.fromMap(item)
    ];
  }

  Future <void> save(List<Payment> payments) async{
    final prefs = await SharedPreferences.getInstance();
    final data = [for(final e in payments) e.toMap()];
    await prefs.setString(_key, jsonEncode(data));
  }
}