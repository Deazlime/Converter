class UnitCategory
{
  final String name;
  final List<String> units;
  final String Function(double, String, String) converter;

  UnitCategory({
    required this.name,
    required this.units,
    required this.converter,
  });
}