import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';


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
    this.iconColor =const Color(0xff545454),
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
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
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
                  color:const Color(0xff111111),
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

  const CustomDropdownButton({
    super.key,
    required this.options,
    required this.onSelected,
    this.hintText = "Select Option",
    this.initialValue,
    this.width = 114,
    this.height = 50,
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

  const CustomAutocompleteNew({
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
  });

  @override
  State<CustomAutocompleteNew> createState() => _CustomAutocompleteNewState();
}

class _CustomAutocompleteNewState extends State<CustomAutocompleteNew> {
  late TextEditingController _controller;
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
    _selectedValue = widget.initialValue;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showTitle && widget.title != null)
          Text(
            widget.title!,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              fontSize: 13,
              color: const Color(0xff111111),
            ),
          ),
        Autocomplete<String>(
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
              _controller.text = selection;
            });
            widget.onSelected(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            _controller = controller;
            return TextField(

              controller: controller,
              focusNode: focusNode,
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
                  borderSide:BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide:BorderSide.none,

                ),
              ),
            );
          },
          optionsViewBuilder:
              (context, onSelected, options) => Align(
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
                      borderRadius:
                      BorderRadius.circular(widget.borderRadius),
                      onTap: () => onSelected(option),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
        ),
      ],
    );
  }
}
