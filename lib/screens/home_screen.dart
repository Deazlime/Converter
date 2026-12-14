import 'package:flutter/material.dart';
import 'package:converter2_ivt41b/models/unit_category.dart';
import 'package:converter2_ivt41b/screens/conversion_screen.dart';
import 'package:converter2_ivt41b/utils/converters.dart';

class HomeScreen extends StatelessWidget
{
  HomeScreen({super.key});

  final List<UnitCategory> categories = [
    UnitCategory(
      name: 'Валюта',
      units: ['USD', 'EUR', 'RUB', 'CNY', 'INR', 'TRY', 'AED', 'THB', 'GBP', 'VND'],
      converter: (v, f, t) => convertValue(v, 'Валюта', f, t),
    ),
  ];

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(title: const Text('Converter', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index)
        {
          final category = categories[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(20),
              title: Text(
                category.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              trailing: Icon(Icons.arrow_forward_ios, size: 24, color: Colors.blue[800]),
              onTap: ()
              {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ConversionScreen(category: category),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}