import 'package:flutter/material.dart';

class CurrencyDropdown extends StatelessWidget {
  const CurrencyDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      items: const [],
      onChanged: (value) {},
    );
  }
}