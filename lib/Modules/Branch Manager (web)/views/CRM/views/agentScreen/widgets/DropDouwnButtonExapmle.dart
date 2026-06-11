import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class DropdownButtonExample extends StatelessWidget {
  final List<String> options; // List of options for the dropdown
  final String initialValue; // Initial selected value
  final Function(String?)? onChanged; // Callback for value changes

  const DropdownButtonExample({
    Key? key,
    required this.options,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensure initialValue is in options to prevent DropdownButton assertion error
    final effectiveValue = options.contains(initialValue) 
        ? initialValue 
        : (options.isNotEmpty ? options.first : null);

    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButton<String>(
        value: effectiveValue,
        onChanged: (String? value) {
          if (value != null && onChanged != null) {
            onChanged!(value);
          }
        },
        underline: const SizedBox(),
        isExpanded: true,
        style: const TextStyle(color: Colors.black), // Default text style
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        selectedItemBuilder: (BuildContext context) {
          return options.map((String value) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(
                value,
              ),
            );
          }).toList();
        },
        items: options.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value), // Default text style
          );
        }).toList(),
      ),
    );
  }
}
