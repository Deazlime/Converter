import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main()
{
  runApp(const ConverterApp());
}

class ConverterApp extends StatelessWidget
{
  const ConverterApp({super.key});
  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}