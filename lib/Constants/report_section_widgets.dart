import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import '../Modules/Admin(web)/controllers/admin_controllers.dart';
import '../Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';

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

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteNew oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue ?? '';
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
          _controller?.text = selection;
        });
        widget.onSelected(selection);
      },
      fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
        _controller=controller;
        return TextField(
          controller: _controller,   // ← use the real controller
          focusNode: focusNode,
          onChanged: widget.onChanged,
          style: widget.textStyle ??
              GoogleFonts.poppins(
                fontWeight: FontWeight.w400,
                fontSize: 12.04,
                color: const Color(0xff111111),
              ),
          inputFormatters: [
            LengthLimitingTextInputFormatter(30),
            FilteringTextInputFormatter.allow(RegExp(r'[0-9A-Za-z ]+')),
          ],
          decoration: InputDecoration(
            suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
            suffixIconConstraints:
            const BoxConstraints(minWidth: 30, minHeight: 24),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            hintText: widget.hintText,
            hintStyle: GoogleFonts.poppins(
                fontSize: 12.04,
                fontWeight: FontWeight.w400,
                color: black1111),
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
  final double width;
  final double height;
    CustomSearchField({
    super.key,
    required this.controller,
    required this.hintText,
     this.width = 250,
     this.height = 50,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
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
class CustomAutocompleteReportExample extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteReportExample({
    super.key,
    required this.initialValue,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteReportExample> createState() =>
      _CustomAutocompleteReportExampleState();
}

class _CustomAutocompleteReportExampleState
    extends State<CustomAutocompleteReportExample> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteReportExample oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = dropdownProvider.salesExecutiveNames
            .where((name) => name.trim().isNotEmpty)
            .map((e) => e.trim())
            .toSet()
            .toList();

        // ✅ Ensure valid dropdown value
        final validInitialValue = _getValidDropdownValue(
          options,
          dropdownProvider.selectedValueforreport,
          widget.initialValue,
        );

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: validInitialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            dropdownProvider.updateSelectedValue(selection);
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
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
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: widget.onChanged,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                  const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25.79),
                   borderSide: BorderSide.none
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none
                  ),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.25,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options.elementAt(index);
                    return InkWell(
                      borderRadius: BorderRadius.circular(25.79),
                      onTap: () => onSelected(option),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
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
      },
    );
  }
}


class CustomAutocompleteReportExampleBM extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteReportExampleBM({
    super.key,
    required this.initialValue,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteReportExampleBM> createState() =>
      _CustomAutocompleteReportExampleBMState();
}

class _CustomAutocompleteReportExampleBMState
    extends State<CustomAutocompleteReportExampleBM> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteReportExampleBM oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = dropdownProvider.salesExecutiveNames
            .where((name) => name.trim().isNotEmpty)
            .map((e) => e.trim())
            .toSet()
            .toList();

        // ✅ Ensure valid dropdown value
        final validInitialValue = _getValidDropdownValue(
          options,
          dropdownProvider.selectedValueforreport,
          widget.initialValue,
        );

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: validInitialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            dropdownProvider.updateSelectedValue(selection);
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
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
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: widget.onChanged,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                  const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none
                  ),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.25,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options.elementAt(index);
                    return InkWell(
                      borderRadius: BorderRadius.circular(25.79),
                      onTap: () => onSelected(option),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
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
      },
    );
  }
}

/// ✅ Helper function to keep behavior same as original Dropdown
String _getValidDropdownValue(
    List<String> options,
    String selectedValue,
    String initialValue,
    ) {
  if (options.contains(selectedValue)) return selectedValue;
  if (options.contains(initialValue)) return initialValue;
  return options.isNotEmpty ? options.first : '';
}

class DropdownButtonReportExample extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonReportExample({
    super.key,
    required this.initialValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        return Container(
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
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child:DropdownButton<String>(
            dropdownColor: whiteFFFF,
            value: _getValidDropdownValue(
              dropdownProvider.salesExecutiveNames,
              dropdownProvider.selectedValueforreport,
              initialValue,
            ),
            onChanged: (String? value) {
              if (value != null) {
                dropdownProvider.updateSelectedValue(value);
                if (onChanged != null) onChanged!(value);
              }
            },
            underline: const SizedBox(),
            isExpanded: true,
            style: GoogleFonts.poppins(
              fontSize: 12.04,
              fontWeight: FontWeight.w400,
              color: black1111,
            ),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            items: dropdownProvider.salesExecutiveNames
                .where((name) => name.trim().isNotEmpty)
                .map((e) => e.trim())
                .toSet()
                .toList()
                .map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                ),
              );
            }).toList(),
          ),



        );
      },
    );
  }
}


class DropdownNewButtonExample extends StatefulWidget {
  final List<String> options;
  final String initialValue;
  final ValueChanged<String?> onChanged;

  const DropdownNewButtonExample({
    Key? key,
    required this.options,
    required this.initialValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<DropdownNewButtonExample> createState() =>
      _DropdownNewButtonExampleState();

}

class _DropdownNewButtonExampleState extends State<DropdownNewButtonExample> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButton<String>(
        dropdownColor: whiteFFFF,
        value: selectedValue,
        underline: const SizedBox(),
        isExpanded: true,
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),

        // 🔹 Selected item builder (for consistent style)
        selectedItemBuilder: (BuildContext context) {
          return widget.options.map((String value) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(
                selectedValue,
                style: const TextStyle(color: Colors.black),
              ),
            );
          }).toList();
        },

        items: widget.options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(option),
          );
        }).toList(),

        onChanged: (String? newValue) {
          if (newValue != null) {
            setState(() {
              selectedValue = newValue;
            });
            widget.onChanged(newValue); // notify parent
          }
        },
      ),
    );
  }
}