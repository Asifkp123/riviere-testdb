import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';

import '../../../Admin(web)/controllers/admin_controllers.dart';

class DropdownButtonExample extends StatelessWidget {
  final List<String> options;
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonExample({
    Key? key,
    required this.options,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String currentValue = getValidDropdownValue(options, initialValue, options.isNotEmpty ? options.first : '');
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButton<String>(
        dropdownColor: whiteFFFF,
        value: currentValue,
        onChanged: (String? value) {
          if (value != null && onChanged != null) {
            onChanged!(value);
          }
        },
        underline: const SizedBox(),
        isExpanded: true,
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        selectedItemBuilder: (BuildContext context) {
          return options.map((String value) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(currentValue),
            );
          }).toList();
        },
        items: options.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      ),
    );
  }
}
class DropdownButtonExampleNew extends StatelessWidget {
  final List<String> options;
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonExampleNew({
    Key? key,
    required this.options,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String currentValue = getValidDropdownValue(options, initialValue, options.isNotEmpty ? options.first : '');
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButton<String>(
        dropdownColor: whiteFFFF,
        value: currentValue,
        onChanged: (String? value) {
          if (value != null && onChanged != null) {
            onChanged!(value);
          }
        },
        underline: const SizedBox(),
        isExpanded: true,
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        selectedItemBuilder: (BuildContext context) {
          return options.map((String value) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(getDisplayProductName(currentValue))
            );
          }).toList();
        },
        items: options.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(getDisplayProductName(value))
          );
        }).toList(),
      ),
    );
  }
}


class DropdownButtonReportExample extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonReportExample({
    Key? key,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        return Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: grey9B9B),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButton<String>(
            dropdownColor: whiteFFFF,
            value: getValidDropdownValue(
              dropdownProvider.salesExecutiveNames,
              dropdownProvider.selectedValueforreport.isEmpty
                  ? initialValue
                  : dropdownProvider.selectedValueforreport,
              initialValue,
            ),
            onChanged: (String? value) {
              if (value != null) {
                dropdownProvider.updateSelectedValue(value);
                if (onChanged != null) {
                  onChanged!(value);
                }
              }
            },
            underline: const SizedBox(),
            isExpanded: true,
            style: const TextStyle(color: Colors.black),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            selectedItemBuilder: (BuildContext context) {
              return dropdownProvider.salesExecutiveNames.map((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    dropdownProvider.selectedValueforreport.isEmpty
                        ? initialValue
                        : dropdownProvider.selectedValueforreport,
                  ),
                );
              }).toList();
            },
            items: dropdownProvider.salesExecutiveNames
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
String getDisplayProductName(String value) {
  switch (value) {
    case "FILLED_FIVE_GALLON_BOTTLE":
      return "Five Gallon";
    default:
      return value;
  }
}
String getValidDropdownValue(List<String> list, String value, String fallback) {
  return list.contains(value) ? value : fallback;
}
