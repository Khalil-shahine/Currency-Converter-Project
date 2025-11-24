// lib/widgets/conversion_explanation.dart
import 'package:flutter/material.dart';
import '../utils/conversion_logic.dart';

class ConversionExplanation extends StatelessWidget {
  final String fromUnit;
  final String toUnit;
  final String category;
  final double inputValue;
  final double result;

  const ConversionExplanation({
    super.key,
    required this.fromUnit,
    required this.toUnit,
    required this.category,
    required this.inputValue,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    // Get formula & explanation from logic
    final formulaInfo = ConversionLogic.getConversionFormula(fromUnit, toUnit);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.purple[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Header row
          Row(
            children: [
              Icon(Icons.calculate, color: Colors.purple[700], size: 20),
              const SizedBox(width: 8),
              Text(
                'Currency Conversion Formula',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple[700],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Formula display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.purple[100]!),
            ),
            child: Text(
              formulaInfo['formula']!,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'monospace',
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 8),

          // Explanation
          Text(
            formulaInfo['explanation']!,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[800],
            ),
          ),

          const SizedBox(height: 12),

          // Example calculation
          if (inputValue != 0) ...[
            Divider(color: Colors.purple[200]),
            Text(
              'Example with $inputValue $fromUnit:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.purple[700],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$inputValue $fromUnit × factor = ${result.toStringAsFixed(4)} $toUnit',
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ],
      ),
    );
  }
}
