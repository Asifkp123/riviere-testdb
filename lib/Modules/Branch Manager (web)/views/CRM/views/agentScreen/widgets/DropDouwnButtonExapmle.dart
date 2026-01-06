import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';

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
    return ChangeNotifierProvider(
      create: (context) =>
          HomeScreenProvider(options: options, initialValue: initialValue),
      child: Consumer<HomeScreenProvider>(
        builder: (context, dropdownProvider, child) {
          return Container(
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: grey9B9B),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: DropdownButton<String>(
              value: dropdownProvider.selectedValue,
              onChanged: (String? value) {
                if (value != null) {
                  dropdownProvider.updateSelectedValue(value);
                  if (onChanged != null) {
                    onChanged!(value);
                  }
                }
              },
              underline: const SizedBox(),
              // Remove the underline
              isExpanded: true,
              style: const TextStyle(color: Colors.black), // Default text style
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
              selectedItemBuilder: (BuildContext context) {
                return dropdownProvider.options.map((String value) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      dropdownProvider.selectedValue,
                    ),
                  );
                }).toList();
              },
              items: dropdownProvider.options
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value), // Default text style
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
