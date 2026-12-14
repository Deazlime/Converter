double _convertCurrency(double value, String from, String to)
{
  const rubRates =
  {
    'RUB': 1.0,
    'USD': 83.25,
    'EUR': 89.56,
    'CNY': 12.46,
    'INR': 0.90,
    'TRY': 1.62,
    'AED': 22.67,
    'THB': 2.44,
    'GBP': 107.27,
    'VND': 0.0032,
  };
  final valueInRub = value * (rubRates[from] ?? 1.0);
  final result = valueInRub / (rubRates[to] ?? 1.0);
  return result;
}
String convertValue(double value, String category, String from, String to) {
  try {
    double result;
    switch (category) {
      case 'Валюта':
        result = _convertCurrency(value, from, to);
        break;
      default:
        throw Exception('Неизвестная категория');
    }
    String formatted;
    if (result.abs() < 0.001 && result != 0)
    {
      formatted = result.toStringAsFixed(5);
    }
    else
    {
      formatted = result.toStringAsFixed(6).replaceAll(RegExp(r'0*$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    return formatted;
  }
  catch (e)
  {
    return 'Ошибка';
  }
}