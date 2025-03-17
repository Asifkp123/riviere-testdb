import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../controllers/customerDetailScreenController.dart';

class TextFormField_Widget_for_RegionDropDown extends StatefulWidget {
  final TextEditingController? controller;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String? title;
  final List<String> dropdownItems;
  final ValueChanged<String>? onChanged;
  final Color? titleColor;
  final Color? borderColor;
  final double? fieldHeight;

  const TextFormField_Widget_for_RegionDropDown({
    super.key,
    this.controller,
    required this.validator,
    this.keyboardType,
    this.length,
    this.title,
    required this.dropdownItems,
    this.onChanged,
    this.titleColor,
    this.borderColor,
    this.fieldHeight,
  });

  @override
  _TextFormField_Widget_for_RegionDropDownState createState() =>
      _TextFormField_Widget_for_RegionDropDownState();
}

class _TextFormField_Widget_for_RegionDropDownState
    extends State<TextFormField_Widget_for_RegionDropDown> {
  String? selectedValue;
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              widget.title ?? "",
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: widget.titleColor ?? Colors.grey.shade600,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Container(
          height: widget.fieldHeight ?? height / 18.7,
          width: widget.length ?? width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            // border: Border.all(color: widget.borderColor ?? Colors.grey),
            color: Colors.white,
          ),
          child: ButtonTheme(
            alignedDropdown: true,  // Adds padding to align with text field
            child: DropdownButtonFormField<String>(
              value: selectedValue,
              alignment: Alignment.centerLeft,
              icon: const Icon(Icons.arrow_drop_down),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                // contentPadding: EdgeInsets.symmetric(horizontal: 10),
                border: InputBorder.none,
              ),
              dropdownColor: Colors.white,
              menuMaxHeight: 300,
              borderRadius: BorderRadius.circular(23),
              hint: Text(
                "Select Region",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              items: widget.dropdownItems.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
                    child: Text(
                      value,
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  selectedValue = newValue;
                });
                if (widget.onChanged != null) {
                  widget.onChanged!(newValue!);
                }
              },
              validator: widget.validator,
              isDense: true,  // Reduces the overall size of dropdown
              isExpanded: false,  // Allows dropdown to be smaller than field
            ),
          ),
        ),

        if (_errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              _errorMessage!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 12,
                  color: Colors.red,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

///stateless regionDropDown

class TextFormFieldWidgetForRegionDropDown extends StatelessWidget {
  final String title;
  final Color titleColor;
  final Color borderColor;
  final String? Function(String?)? validator;

  const TextFormFieldWidgetForRegionDropDown({
    super.key,
    required this.title,
    required this.titleColor,
    required this.borderColor,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer2<CustomerdetailscreenProvider, AdminProvider>(
      builder: (context, customerProvider, adminProvider, _) {
        // Ensure there are no duplicate region IDs in the list
        final uniqueRegions = <String, RegionModel>{};
        for (var region in adminProvider.regionModelList) {
          uniqueRegions[region.regionId] = region;
        }
        final uniqueRegionList = uniqueRegions.values.toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: titleColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            ButtonTheme(
              alignedDropdown: true,
              child: DropdownButtonFormField<String>(
                // value: customerProvider.selectedRegionId,
                alignment: Alignment.centerLeft,
                isExpanded: true,
                menuMaxHeight: 300,
                dropdownColor: Colors.white,
                selectedItemBuilder: (BuildContext context) {
                  return uniqueRegionList.map<Widget>((RegionModel item) {
                    return Container(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        item.regionName,
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    );
                  }).toList();
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                hint: const Text("Select Region"),
                validator: validator,
                items: uniqueRegionList.map((RegionModel item) {
                  return DropdownMenuItem<String>(
                    value: item.regionId,
                    child: Text(
                      item.regionName,
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    customerProvider.updateSelectedRegion(newValue);
                    customerProvider.getRouteDetails(newValue,context);
                    adminProvider.filterRoutesByRegion(newValue);
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
