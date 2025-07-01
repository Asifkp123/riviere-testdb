import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';

import '../../../Admin(web)/controllers/admin_controllers.dart';

class DropdownButtonExample extends StatefulWidget {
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
  State<DropdownButtonExample> createState() => _DropdownButtonExampleState();
}

class _DropdownButtonExampleState extends State<DropdownButtonExample> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          HomeScreenProvider(options: widget.options, initialValue: widget.initialValue),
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
              dropdownColor: whiteFFFF,
              value: dropdownProvider.selectedValue,
              onChanged: (String? value) {
                if (value != null) {
                  dropdownProvider.updateSelectedValue(value);
                  if (widget.onChanged != null) {
                    widget.onChanged!(value); // ✅ Trigger callback
                  }
                }
              },
              underline: const SizedBox(),
              isExpanded: true,
              style: const TextStyle(color: Colors.black),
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
                  child: Text(value),
                );
              }).toList(),
            ),
          );
        },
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
String getValidDropdownValue(List<String> list, String value, String fallback) {
  return list.contains(value) ? value : fallback;
}