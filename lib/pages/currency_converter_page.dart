// lib/pages/currency_converter_page.dart
import 'package:flutter/material.dart';
import '../widgets/currency_dropdown.dart';
import '../widgets/result_display.dart';
import '../widgets/conversion_info.dart';
import '../widgets/conversion_explanation.dart';
import '../utils/conversion_logic.dart';

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  String fromCurrency = 'USD';
  String toCurrency = 'EUR';
  double inputValue = 0;
  double result = 0;

  @override
  void initState() {
    super.initState();
    convert();
  }

  // Perform conversion
  void convert() {
    setState(() {
      result = ConversionLogic.convert(fromCurrency, toCurrency, inputValue);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Converter'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // Input amount
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter amount',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.attach_money),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    setState(() {
                      inputValue = 0;
                      convert();
                    });
                  },
                ),
              ),
              onChanged: (value) {
                inputValue = double.tryParse(value) ?? 0;
                convert();
              },
            ),

            const SizedBox(height: 20),

            // From currency
            CurrencyDropdown(
              value: fromCurrency,
              label: 'From',
              onChanged: (val) {
                setState(() {
                  fromCurrency = val!;
                  convert();
                });
              },
            ),

            const SizedBox(height: 12),

            // To currency
            CurrencyDropdown(
              value: toCurrency,
              label: 'To',
              onChanged: (val) {
                setState(() {
                  toCurrency = val!;
                  convert();
                });
              },
            ),

            const SizedBox(height: 30),

            // Result display
            ResultDisplay(
              inputValue: inputValue,
              fromUnit: fromCurrency,
              result: result,
              toUnit: toCurrency,
            ),

            const SizedBox(height: 20),

            // Conversion formula and explanation
            ConversionExplanation(
              fromUnit: fromCurrency,
              toUnit: toCurrency,
              category: 'Currency',
              inputValue: inputValue,
              result: result,
            ),

            const SizedBox(height: 20),

            // About section
            ConversionInfo(currentCategory: 'Currency'),
          ],
        ),
      ),
    );
  }
}
