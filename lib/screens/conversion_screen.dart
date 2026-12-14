import 'package:flutter/material.dart';
import 'package:converter2_ivt41b/models/unit_category.dart';
import '../widgets/swap_buttons.dart';

class ConversionScreen extends StatefulWidget
{
  final UnitCategory category;

  const ConversionScreen({super.key, required this.category});

  @override
  State<ConversionScreen> createState() => _ConversionScreenState();
}

class _ConversionScreenState extends State<ConversionScreen> {
  final TextEditingController _controller = TextEditingController();
  String _fromUnit = '';
  String _toUnit = '';
  String _result = '';

  @override
  void initState() {
    super.initState();
    final units = widget.category.units;
    _fromUnit = units[0];
    _toUnit = units[1];
  }

  void _convert() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() {
        _result = 'Введите число';
      });
      return;
    }

    try {
      final value = double.parse(text);
      final res = widget.category.converter(value, _fromUnit, _toUnit);
      setState(() {
        _result = res;
      });
    }
    catch (e) {
      setState(() {
        _result = 'Некорректное число';
      });
    }
  }

  void _swapUnits() {
    setState(() {
      final temp = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = temp;
      _convert();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue[800],
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Введите значение',
                labelStyle: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w600),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue[800]!, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              onChanged: (_) => _convert(),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _fromUnit,
                    isDense: true,
                    dropdownColor: Colors.white,
                    elevation: 8,
                    items: widget.category.units
                        .map((u) =>
                        DropdownMenuItem(
                          value: u,
                          child: Text(
                            u,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _fromUnit = val;
                        });
                        _convert();
                      }
                    },
                    decoration: InputDecoration(
                      labelText: 'Из',
                      labelStyle: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                SwapButton(onPressed: _swapUnits),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _toUnit,
                    isDense: true,
                    dropdownColor: Colors.white,
                    elevation: 8,
                    items: widget.category.units
                        .map((u) =>
                        DropdownMenuItem(
                          value: u,
                          child: Text(
                            u,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _toUnit = val;
                        });
                        _convert();
                      }
                    },
                    decoration: InputDecoration(
                      labelText: 'В',
                      labelStyle: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              _result,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}