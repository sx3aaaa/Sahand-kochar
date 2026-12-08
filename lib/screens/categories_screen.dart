import'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../models/payment.dart';
import '../widgets/category_chips.dart';
import '../widgets/payment_tile.dart';

class CategoriesScreen extends StatelessWidget {
  final List<Payment> payments;

  const CategoriesScreen({
    super.key,
    required this.payments,
  });
int _TotalFor(String category){
  int total = 0;
  for(final e in payments){
if(e.category == category)
total+= e.amount;
  }
  return total;
}

int _CountFor(String category){
  int count = 0 ;
  for (final e in payments){
    if(e.category == category)
      count++;
  }
  return count;
}


@override
  Widget build(BuildContext context) {
    final names = categories.sublist(1);
    return Scaffold(
      appBar: AppBar(
        title: Text('categories'),

      ),
body : GridView.builder(
  padding: EdgeInsets.all(16),
  itemCount: names.length,
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  mainAxisSpacing: 12,
  crossAxisSpacing: 12
  ),

  itemBuilder: (context, index){
    final name = names[index];
    return Card(child: Column(children:[
      Icon(iconFor(name), size: 40),
      SizedBox(height: 8),
      Text(name),
      Text(formatIqd(_TotalFor(name)),)
    ],
    ));
  }
  ),
    );
  }
  }