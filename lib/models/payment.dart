// A single money payment in GenTrack.
class Payment {
  final String title;
  final int amount; // in Iraqi dinar (IQD)
  final String category;
  final DateTime date;

  Payment({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  @override
  String toString() => '$title ($category): ${formatIqd(amount)}';

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      date: DateTime.parse(map['date']),
    );
  }
}

// Sample data until users can add their own payments.
final List<Payment> samplePayments = [
  Payment(title: 'Ampere fee', amount: 8000,
      category: 'Generator', date: DateTime(2026, 10, 12)),
  Payment(title: 'Mains bill', amount: 1500,
      category: 'Mains', date: DateTime(2026, 10, 12)),
  Payment(title: 'Diesel', amount: 35000,
      category: 'Fuel', date: DateTime(2026, 10, 10)),
  Payment(title: 'Electrician', amount: 12000,
      category: 'Repairs', date: DateTime(2026, 10, 9)),
  Payment(title: 'Extra amperes', amount: 27500,
      category: 'Generator', date: DateTime(2026, 10, 8)),
  Payment(title: 'Late fee', amount: 6000,
      category: 'Mains', date: DateTime(2026, 10, 7)),
  Payment(title: 'Engine oil', amount: 10000,
      category: 'Fuel', date: DateTime(2026, 10, 5)),
  Payment(title: 'New cable', amount: 5000,
      category: 'Repairs', date: DateTime(2026, 10, 4)),
];

// Adds up the amounts of all payments in the list.
int totalOf(List<Payment> payments) {
  int total = 0;
  for (final e in payments) {
    total += e.amount;
  }
  return total;
}

// 35000 -> 'IQD 35,000'
String formatIqd(int amount) {
  final digits = amount.toString();
  String result = '';
  for (int i = 0; i < digits.length; i++) {
    final left = digits.length - i; // digits still to write
    if (i > 0 && left % 3 == 0) {
      result += ',';
    }
    result += digits[i];
  }
  return 'IQD $result';
}

// DateTime(2026, 10, 12) -> '12/10/2026'
String formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';