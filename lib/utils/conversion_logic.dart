// lib/utils/conversion_logic.dart
class ConversionLogic {
  // List of supported currencies
  static final List<String> currencies = [
    'USD', 'EUR', 'GBP', 'JPY', 'CAD', 'AUD', 'CHF', 'CNY'
  ];

  // Fixed conversion rates relative to USD
  static final Map<String, double> rates = {
    'USD': 1.0,
    'EUR': 0.92,
    'GBP': 0.82,
    'JPY': 145.0,
    'CAD': 1.34,
    'AUD': 1.47,
    'CHF': 0.91,
    'CNY': 7.28,
  };

  // Convert amount from one currency to another
  static double convert(String from, String to, double amount) {
    double usdAmount = amount / rates[from]!; // first convert to USD
    return usdAmount * rates[to]!;            // then to target currency
  }

  // Return formula & explanation for display
  static Map<String, String> getConversionFormula(String from, String to) {
    double factor = rates[to]! / rates[from]!;
    return {
      'formula': '$to = $from × ${factor.toStringAsFixed(5)}',
      'explanation': 'Multiply $from by ${factor.toStringAsFixed(5)} to get $to'
    };
  }
}
