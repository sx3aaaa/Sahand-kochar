import 'package:flutter/material.dart';
import '../models/payment.dart';
import '../services/payment_storage.dart';
import '../widgets/category_chips.dart';
import '../widgets/payment_list.dart';
import '../widgets/summary_card.dart';
import 'payment_details_screen.dart';
import 'categories_screen.dart';
import 'add_payment_screen.dart';
import 'rates_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // The state of this screen:
  final PaymentStorage _storage = PaymentStorage();
  List<Payment> _payments = []; // filled by _load()
  String _category = 'All';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // Reads the saved payments from the phone.
  Future<void> _load() async {
    final loaded = await _storage.load();
    if (!mounted) return;
    setState(() {
      _payments = loaded;
      _loading = false;
    });
  }

  // Only the payments of the selected category.
  List<Payment> _filtered() {
    if (_category == 'All') return _payments;
    final result = <Payment>[];
    for (final e in _payments) {
      if (e.category == _category) result.add(e);
    }
    return result;
  }

  void _openCategories() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoriesScreen(payments: _payments),
      ),
    );
  }

  // Opens the form and waits for the new payment.
  Future<void> _addPayment() async {
    final created = await Navigator.push<Payment>(
      context,
      MaterialPageRoute(builder: (context) => const AddPaymentScreen()),
    );
    if (!mounted || created == null) return; // back pressed
    setState(() {
      _payments.insert(0, created);
    });
    _storage.save(_payments); // save 1 of 3
  }

  void _deletePayment(Payment payment) {
    final index = _payments.indexOf(payment);
    setState(() {
      _payments.remove(payment);
    });
    _storage.save(_payments); // save 2 of 3
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted ${payment.title}'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _payments.insert(
                index.clamp(0, _payments.length).toInt(),
                payment,
              );
            });
            _storage.save(_payments); // save 3 of 3
          },
        ),
      ),
    );
  }

  // Opens the details screen and waits until the user comes back.
  Future<void> _openDetails(Payment payment) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentDetailsScreen(payment: payment),
      ),
    );
    if (deleted == true) {
      _deletePayment(payment);
    }
  }

  void _selectCategory(String category) {
    setState(() {
      _category = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final visible = _filtered();
    final card = SummaryCard(total: totalOf(visible));
    final chips = CategoryChips(
      selected: _category,
      onSelected: _selectCategory,
    );
    final list = PaymentList(
      payments: visible,
      onTap: _openDetails,
      ondelete: _deletePayment,
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('GenTrack'),
        actions: [
          IconButton(
            icon: const Icon(Icons.currency_exchange),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      RatesScreen(total: totalOf(_payments)),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.grid_view),
            onPressed: _openCategories,
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
          IconButton(
            icon: Icon(
              widget.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 600) {
                  return Column(
                    children: [card, chips, Expanded(child: list)],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 360,
                      child: Column(children: [card, chips]),
                    ),
                    Expanded(child: list),
                  ],
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addPayment,
        child: const Icon(Icons.add),
      ),
    );
  }
}