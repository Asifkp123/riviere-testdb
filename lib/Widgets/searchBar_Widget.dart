import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../Constants/myColors.dart';
import '../Modules/SalesManager/modalClass/modalClass.dart';
import '../Modules/Salesman/controllers/customerDetailScreenController.dart';

class SearchBar_Widget extends StatefulWidget {
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final String? label;
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final void Function()? onTap;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final void Function()? onClear; // Changed to parameterless
  final Widget? suffixIcon;
  final String? selectedContainer;
  final Widget? containerWidget;
  final Color? borderColor;
  final double? borderRadius;
  final double? iconSize;
  final double? fontSize;
  final bool? readOnly;
  final TextInputAction? textInputAction;

  const SearchBar_Widget({
    super.key,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.label,
    this.textColor,
    this.hintText,
    this.suffixIcon,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.selectedContainer,
    this.containerWidget,
    this.borderRadius,
    this.borderColor,
    this.iconSize,
    this.fontSize,
    this.onTap,
    this.onSubmitted,
    this.readOnly,
    this.onClear,
    this.textInputAction,
  });

  @override
  State<SearchBar_Widget> createState() => SearchBarWidgetState();
}

class SearchBarWidgetState extends State<SearchBar_Widget> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    // Initialize controller with provider's search query
    final provider = Provider.of<Servicerequestcontrollers>(context, listen: false);
    _controller.text = provider.searchQuery;
    // Sync controller with provider changes
    _controller.addListener(() {
      if (_controller.text != provider.searchQuery) {
        provider.setSearchQuery(_controller.text);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
  void clear() {
    _controller.clear();
    final provider = Provider.of<MainProvider>(context, listen: false);
    provider.clearSearchQuery();
    _focusNode.unfocus();
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<Servicerequestcontrollers>(
      builder: (context, provider, child) {
        if (_controller.text != provider.searchQuery) {
          _controller.text = provider.searchQuery;
        }
        return SizedBox(
          height: widget.boxHeight ?? 50,
          width: widget.length ?? width / 1,
          child: TextField(
            textInputAction: widget.textInputAction,
            onSubmitted: widget.onSubmitted,
            readOnly: widget.readOnly ?? false,
            onTap: widget.onTap,
            controller: widget.controller,
            focusNode: widget.focusNode,
            onChanged: (value) {
              provider.setSearchQuery(value); // Update search query in MainProvider
              if (widget.onChanged != null) widget.onChanged!(value);
            },
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.only(bottom: 11),
              filled: true,
              fillColor: Colors.white, // Replace whiteFFFF
              hintText: widget.label ?? "Search Serial Number, Product",
              hintStyle: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: widget.fontSize ?? 14, // Replace font14
                  fontWeight: FontWeight.w500, // Replace wt400
                  color: widget.textColor ?? Colors.grey, // Replace grey5454
                ),
              ),
              prefixIcon: widget.containerWidget ??
                  Icon(
                    Icons.search,
                    color: widget.iconColor ?? Colors.black, // Replace black0000
                    size: widget.iconSize ?? 24,
                  ),
              suffixIcon: widget.suffixIcon ??
                  (widget.controller != null && widget.controller!.text.isNotEmpty
                      ? IconButton(
                    icon: Icon(Icons.clear, color: widget.iconColor ?? Colors.black),
                    onPressed: () {
                      widget.controller!.clear();
                      // provider.clearSearchQuery(); // Clear search query
                      if (widget.onClear != null) widget.onClear!();
                    },
                  )
                      : null),
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? Colors.grey, // Replace greyDEDEDE
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? Colors.grey, // Replace greyDEDEDE
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Colors.grey, // Replace greyDEDEDE
                  width: 1,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class SearchBar_WidgetForCustomers extends StatelessWidget {
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final String? label;
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final Widget? suffixIcon;
  final String? selectedContainer;
  final Widget? containerWidget;
  final Color? borderColor;
  final double? borderRadius;
  final double? iconSize;
  final double? fontSize;

  const SearchBar_WidgetForCustomers({
    super.key,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.label,
    this.textColor,
    this.hintText,
    this.suffixIcon,
    this.controller,
    this.onChanged,
    this.selectedContainer,
    this.containerWidget,
    this.borderRadius,
    this.borderColor,
    this.iconSize,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<CustomerDetailsProvider>(
      builder: (context, custPro, child) {
        return Focus(
          onFocusChange: (hasFocus) {
            custPro.setSearchBarFocus(hasFocus);
          },
          child: SizedBox(
            height: boxHeight ?? 50,
            width: length ?? width / 1,
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              onTap: () {
                custPro.setSearchBarFocus(true);
              },
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.only(bottom: 11),
                filled: true,
                fillColor: whiteFFFF,
                hintText: label,
                hintStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: fontSize ?? font14,
                    fontWeight: wt400,
                    color: textColor ?? grey5454,
                  ),
                ),
                prefixIcon: containerWidget ??
                    Icon(
                      Icons.search,
                      color: iconColor ?? black0000,
                      size: iconSize,
                    ),
                suffixIcon: suffixIcon,
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(
                    (borderRadius ?? 12),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(
                    (borderRadius ?? 12),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(borderRadius ?? 12),
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
