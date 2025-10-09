import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';

class ExcelDownloadButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color borderColor;
  final Color backgroundColor;
  final Color iconColor;
  final double borderRadius;
  final EdgeInsets padding;
  final String iconPath;

  const ExcelDownloadButton({
    super.key,
    required this.onTap,
    this.borderColor = const Color(0xFF2C3F9D),
    this.backgroundColor = Colors.white,
    this.iconColor = const Color(0xFF2C3F9D),
    this.borderRadius = 30,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
    this.iconPath = 'assets/icons/excel.png',
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(borderRadius),
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(  boxShadow: [
          BoxShadow(
            color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],

          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconPath,
              scale: 4,
              color: iconColor,
            ),
          ],
        ),
      ),
    );
  }
}

class RefreshButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color borderColor;
  final Color iconColor;
  final double size;
  final double iconSize;

  const RefreshButton({
    super.key,
    required this.onTap,
    this.borderColor = const Color(0xFF9B9B9B),
    this.iconColor = const Color(0xFF000000),
    this.size = 50,
    this.iconSize = 30,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(size / 2),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: clFFFFFF,
          boxShadow: [
            BoxShadow(
              color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
              spreadRadius: -1,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
              spreadRadius: -1,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
          shape: BoxShape.circle,
          border: Border.all(color: borderColor),
        ),
        child: Center(
          child: Icon(
            Icons.replay,
            size: iconSize,
            color: iconColor,
          ),
        ),
      ),
    );
  }
}

class SearchButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color iconColor;
  final double size;

  const SearchButton({
    super.key,
    required this.onTap,
    this.backgroundColor = const Color(0xFF2C3F9D),
    this.iconColor = Colors.white,
    this.size = 50.0,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(

      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
              spreadRadius: -1,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
              spreadRadius: -1,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          Icons.search,
          color: iconColor,
          size: 20,
        ),
      ),
    );
  }
}
class CustomFilterButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final IconData trailingIcon;
  final Color iconColor;
  final double width;
  final double height;

  const CustomFilterButton({
    super.key,
    required this.text,
    required this.onTap,
    this.trailingIcon = Icons.calendar_month,
    this.iconColor = const Color(0xff545454),
    this.width = 114,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25.79),
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.79),
          color: clFFFFFF,
          border: Border.all(
            width: 0.86,
            color: const Color(0xff9b9b9b),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
              spreadRadius: -1,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
              spreadRadius: -1,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff111111),
                  fontSize: 12.04,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 11.38),
            Icon(trailingIcon, color: iconColor, size: 22),
          ],
        ),
      ),
    );
  }
}

class CustomDropdownButton extends StatelessWidget {
  final List<String> options;
  final ValueChanged<String> onSelected;
  final String hintText;
  final String? initialValue;
  final double width;
  final double height;
  void Function(String)? onChanged;


   CustomDropdownButton({
    super.key,
    required this.options,
    required this.onSelected,
    this.hintText = "Select Option",
    this.initialValue,
    this.width = 114,
    this.height = 50,
    this.onChanged,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.79),
        color: clFFFFFF,
        border: Border.all(
          width: 0.86,
          color: const Color(0xff9b9b9b),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: CustomAutocompleteNew(
        onChanged: onChanged,
        showTitle: false,
        title: "",
        hintText: hintText,
        options: options,
        initialValue: initialValue,
        onSelected: onSelected,

        borderRadius: 25.79,
        borderColor: const Color(0xff9b9b9b),
        textStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w400,
          color: const Color(0xff111111),
          fontSize: 12.04,
        ),
      ),
    );
  }
}

class CustomAutocompleteNew extends StatefulWidget {
  final List<String> options;
  final ValueChanged<String> onSelected;
  final String hintText;
  final String? title;
  final bool showTitle;
  final double borderRadius;
  final Color borderColor;
  final TextStyle? textStyle;
  final String? initialValue;
  void Function(String)? onChanged;


   CustomAutocompleteNew({
    super.key,
    required this.options,
    required this.onSelected,
    this.hintText = 'Select Option',
    this.title,
    this.showTitle = true,
    this.borderRadius = 25.79,
    this.borderColor = const Color(0xff9b9b9b),
    this.textStyle,
    this.initialValue,
    this.onChanged,

  });

  @override
  State<CustomAutocompleteNew> createState() => _CustomAutocompleteNewState();
}

class _CustomAutocompleteNewState extends State<CustomAutocompleteNew> {
  TextEditingController? _controller;
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
    _selectedValue = widget.initialValue;
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteNew oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue ?? '';
      _selectedValue = widget.initialValue;
    }
  }

  @override
  void dispose() {
    // ✅ Only dispose if it's the controller we created ourselves
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Autocomplete<String>(
      optionsMaxHeight: 45,
      initialValue: TextEditingValue(text: widget.initialValue ?? ''),
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text.isEmpty) {
          return widget.options;
        }
        return widget.options.where((String option) {
          return option
              .toLowerCase()
              .contains(textEditingValue.text.toLowerCase());
        });
      },
      onSelected: (String selection) {
        setState(() {
          _selectedValue = selection;
          _controller?.text = selection;
        });
        widget.onSelected(selection);
      },
      fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
        // ⚠️ DO NOT override your _controller reference with Flutter’s controller
        // Instead, sync text manually
        controller.text = _controller?.text ?? '';

        return TextField(
          controller: controller,
          focusNode: focusNode,
          onChanged:widget.onChanged,

          style: widget.textStyle ??
              GoogleFonts.poppins(
                fontWeight: FontWeight.w400,
                fontSize: 12.04,
                color: const Color(0xff111111),
              ),
          decoration: InputDecoration(
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            hintText: widget.hintText,
            hintStyle: GoogleFonts.poppins(
              fontWeight: FontWeight.w400,
              fontSize: 12.04,
              color: const Color(0xff9b9b9b),
            ),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide.none,
            ),
          ),
        );
      },
      optionsViewBuilder: (context, onSelected, options) => Align(
        alignment: Alignment.topLeft,
        child: Material(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          elevation: 3,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.25,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(widget.borderRadius),
            ),
            child: ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: options.length,
              itemBuilder: (context, index) {
                final option = options.elementAt(index);
                return InkWell(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  onTap: () => onSelected(option),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    child: Text(
                      option,
                      style: widget.textStyle ??
                          GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            fontSize: 12.04,
                            color: const Color(0xff111111),
                          ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}


class CustomSearchField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
   CustomSearchField({
    super.key,
    required this.controller,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        border: Border.all(
          width: 0.86,
          color: const Color(0xff9b9b9b),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: GoogleFonts.poppins(
            fontSize: 14, fontWeight: FontWeight.w400, color: black1111),
        decoration: InputDecoration(

          fillColor: Colors.white,
          filled: true,
          hintText: hintText,
          hintStyle: GoogleFonts.poppins(
              fontSize: 14, fontWeight: FontWeight.w400, color: cl9B9B9B),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 10.0),
            child: Icon(
              Icons.search,
              color: cl9B9B9B,
            ),
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(30.0)),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(30.0)),
          ),
          disabledBorder: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(30.0)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(30.0)),
          ),
        ),
      ),
    );
  }
}
