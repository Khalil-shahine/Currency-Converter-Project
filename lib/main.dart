// lib/main.dart
import 'package:flutter/material.dart';
import 'pages/currency_converter_page.dart'; // updated page import

void main() {
  runApp(const CurrencyConverterApp());
}

class CurrencyConverterApp extends StatelessWidget {
  const CurrencyConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Currency Converter',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple, // different theme
        useMaterial3: true,
      ),
      home: const CurrencyConverterPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
