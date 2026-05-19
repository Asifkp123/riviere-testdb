import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/myColors.dart';

class CustomPopupDropdown extends StatefulWidget {
  final String title;
  final List<String> items;
  final String selectedValue;
  final double width;
  final double innerWidth;
  final Function(String) onSelect;

  const CustomPopupDropdown({
    super.key,
    required this.title,
    required this.items,
    required this.selectedValue,
    required this.onSelect,
    required this.width,
    required this.innerWidth,
  });

  @override
  State<CustomPopupDropdown> createState() => _CustomPopupDropdownState();
}

class _CustomPopupDropdownState extends State<CustomPopupDropdown> {
  OverlayEntry? _overlayEntry;

  void showPopup() {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // 🔹 Tap outside to close popup
          Positioned.fill(
            child: GestureDetector(
              onTap: hidePopup,
              behavior: HitTestBehavior.translucent,
              child: Container(color: Colors.transparent),
            ),
          ),

          // 🔹 Popup dropdown list
          Positioned(
            left: offset.dx,
            top: offset.dy + size.height + 6,
            width: widget.width,
            child: Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: clFFFFFF,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Select ${widget.title}",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: grey5454
                      ),
                    ),
                    sizedBoxHT8,
                    Container(
                      alignment: Alignment.centerLeft,
                      width: widget.innerWidth  ,
                      padding: const EdgeInsets.symmetric(vertical: 11.5,horizontal: 8),
                      color: blueDBF3FF,
                      child: Text(
                        widget.title,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: black1111,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 250,
                      child: SingleChildScrollView(
                        child: Column(
                          children: widget.items.map(
                                (item) => InkWell(
                              onTap: () {
                                widget.onSelect(item);
                                hidePopup();
                              },
                              child: Container(
                                alignment: Alignment.centerLeft,
                                width: widget.innerWidth  ,
                                height: 50,
                                margin: EdgeInsets.symmetric(vertical: 0),
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                color: item == widget.selectedValue
                                    ?whiteF5F5
                                    : Colors.white,
                                child: Text(
                                  item,
                                  style: GoogleFonts.inter(
                                    color: black2129,
                                    fontSize: 16,
                                    fontWeight:  FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void hidePopup() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: showPopup,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          widget.selectedValue.isEmpty || widget.selectedValue == 'Region' 
              ? "Select ${widget.title}" 
              : widget.selectedValue,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: widget.selectedValue.isEmpty || widget.selectedValue == 'Region' 
                ? Colors.black54 
                : Colors.black,
          ),
        ),
      ),
    );
  }
}
class CustomPopupDropdown2 extends StatefulWidget {
  final String title;
  final List<Map<String, String>> items;
  final Map<String, String>? selectedValue;
  final double width;
  final double innerWidth;
  final Function(Map<String, String>) onSelect;

  const CustomPopupDropdown2({
    super.key,
    required this.title,
    required this.items,
    required this.onSelect,
    required this.width,
    required this.innerWidth,
    this.selectedValue,
  });

  @override
  State<CustomPopupDropdown2> createState() => _CustomPopupDropdown2State();
}

class _CustomPopupDropdown2State extends State<CustomPopupDropdown2> {
  OverlayEntry? _overlayEntry;

  void showPopup() {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // 🔹 Tap outside to close popup
          Positioned.fill(
            child: GestureDetector(
              onTap: hidePopup,
              behavior: HitTestBehavior.translucent,
              child: Container(color: Colors.transparent),
            ),
          ),

          // 🔹 Popup container
          Positioned(
            left: offset.dx,
            top: offset.dy + size.height + 6,
            width: widget.width,
            child: Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 🔹 Title
                    Text(
                      "Select ${widget.title}",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // 🔹 Table header
                    Container(
                      color: const Color(0xFFDBF3FF),
                      padding: const EdgeInsets.symmetric(vertical: 11.5, horizontal: 8),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text(
                              "EMP.ID",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              "Sales Executive",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // 🔹 Scrollable area
                    SizedBox(
                      height: 250, // 👈 fixed height
                      child: SingleChildScrollView(
                        child: Column(
                          children: widget.items.map((item) {
                            final isSelected = widget.selectedValue != null &&
                                widget.selectedValue!['id'] != null &&
                                item['id'] != null &&
                                widget.selectedValue!['id'] == item['id'];
                            return InkWell(
                              onTap: () {
                                try {
                                  if (item != null && item['id'] != null && item['name'] != null) {
                                    if (widget.onSelect != null) {
                                      widget.onSelect(item);
                                    } else {
                                      print("⚠️ widget.onSelect is null!");
                                    }
                                  } else {
                                    print("⚠️ Null item or invalid fields: $item");
                                  }
                                } catch (e, st) {
                                  print("🚨 Error in onTap: $e\n$st");
                                }
                                hidePopup();
                              },
                              child: Container(
                                color: isSelected
                                    ? const Color(0xFFF5F5F5)
                                    : Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 12),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        item['id'] ?? '',
                                        style: GoogleFonts.inter(
                                          color: Colors.black87,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        item['name'] ?? '',
                                        style: GoogleFonts.inter(
                                          color: Colors.black87,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void hidePopup() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: showPopup,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          widget.selectedValue?['name'] ?? "Select ${widget.title}",
          style: GoogleFonts.poppins(fontSize: 14),
        ),
      ),
    );
  }
}

Widget customTextField({
  required String title,
  required TextEditingController controller,
  String hintText = '',
  int maxLines = 1,
  double width = 260,
TextInputType? keyboardType,
  List<TextInputFormatter>? inputFormatters,
}) {
  return SizedBox(
    width: width,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// TITLE
        Text(
          title,
          style: GoogleFonts.poppins(
            color: grey5454,
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 2),

        /// TEXT FIELD
        Container(
          height: maxLines == 1 ? 40 : null,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),

          child: TextFormField(
            controller: controller,
            maxLines: maxLines,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.w400,
            ),
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black54,
                fontWeight: FontWeight.w400,
              ),

              border: InputBorder.none,

              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: maxLines == 1 ? 10 : 12,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
