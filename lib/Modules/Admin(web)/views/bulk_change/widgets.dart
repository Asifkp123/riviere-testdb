import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/myColors.dart';

// class CustomPopupDropdown extends StatefulWidget {
//   final String title;
//   final List<String> items;
//   final String selectedValue;
//   final double width;
//   final double innerWidth;
//   final Function(String) onSelect;
//
//   const CustomPopupDropdown({
//     super.key,
//     required this.title,
//     required this.items,
//     required this.selectedValue,
//     required this.onSelect,
//     required this.width,
//     required this.innerWidth,
//   });
//
//   @override
//   State<CustomPopupDropdown> createState() => _CustomPopupDropdownState();
// }
//
// class _CustomPopupDropdownState extends State<CustomPopupDropdown> {
//   OverlayEntry? _overlayEntry;
//
//   void showPopup() {
//     final RenderBox renderBox = context.findRenderObject() as RenderBox;
//     final Offset offset = renderBox.localToGlobal(Offset.zero);
//     final Size size = renderBox.size;
//
//     _overlayEntry = OverlayEntry(
//       builder: (context) => Stack(
//         children: [
//           // 🔹 Tap outside to close popup
//           Positioned.fill(
//             child: GestureDetector(
//               onTap: hidePopup,
//               behavior: HitTestBehavior.translucent,
//               child: Container(color: Colors.transparent),
//             ),
//           ),
//
//           // 🔹 Popup dropdown list
//           Positioned(
//             left: offset.dx,
//             top: offset.dy + size.height + 6,
//             width: widget.width,
//             child: Material(
//               elevation: 3,
//               borderRadius: BorderRadius.circular(16),
//               color: Colors.white,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 24),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   color: clFFFFFF,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       "Select ${widget.title}",
//                       style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 16,
//                           color: grey5454
//                       ),
//                     ),
//                     sizedBoxHT8,
//                     Container(
//                       alignment: Alignment.centerLeft,
//                       width: widget.innerWidth  ,
//                       padding: const EdgeInsets.symmetric(vertical: 11.5,horizontal: 8),
//                       color: blueDBF3FF,
//                       child: Text(
//                         widget.title,
//                         style: GoogleFonts.poppins(
//                           fontSize: 14,
//                           color: black1111,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 250,
//                       child: SingleChildScrollView(
//                         child: Column(
//                           children: widget.items.map(
//                                 (item) => InkWell(
//                               onTap: () {
//                                 widget.onSelect(item);
//                                 hidePopup();
//                               },
//                               child: Container(
//                                 alignment: Alignment.centerLeft,
//                                 width: widget.innerWidth  ,
//                                 height: 50,
//                                 margin: EdgeInsets.symmetric(vertical: 0),
//                                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                                 color: item == widget.selectedValue
//                                     ?whiteF5F5
//                                     : Colors.white,
//                                 child: Text(
//                                   item,
//                                   style: GoogleFonts.inter(
//                                     color: black2129,
//                                     fontSize: 16,
//                                     fontWeight:  FontWeight.w400,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ).toList(),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//
//     Overlay.of(context).insert(_overlayEntry!);
//   }
//
//   void hidePopup() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: showPopup,
//       child: Container(
//         height: 40,
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         alignment: Alignment.centerLeft,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               blurRadius: 4,
//               offset: const Offset(0, 1),
//             ),
//           ],
//         ),
//         child: Text(
//           widget.selectedValue.isEmpty || widget.selectedValue == 'Region'
//               ? "Select ${widget.title}"
//               : widget.selectedValue,
//           style: GoogleFonts.poppins(
//             fontSize: 14,
//             color: widget.selectedValue.isEmpty || widget.selectedValue == 'Region'
//                 ? Colors.black54
//                 : Colors.black,
//           ),
//         ),
//       ),
//     );
//   }
// }


/// Holds everything that used to live inside `_CustomPopupDropdownState`:
/// the OverlayEntry, the search TextEditingController, and the filtered
/// list. It's a ChangeNotifier owned by a ChangeNotifierProvider, so
/// Provider disposes it (and closes the overlay) automatically when the
/// dropdown leaves the tree — same correctness as the old State.dispose(),
/// without needing the public widget to be Stateful.
class _DropdownController extends ChangeNotifier {
  _DropdownController({required String initialValue, required this.title})
      : _lastSelectedValue = initialValue {
    searchController.text = _displayValue(initialValue);
  }

  final String title;
  final TextEditingController searchController = TextEditingController();

  OverlayEntry? _overlayEntry;
  List<String> filteredItems = [];
  String _lastSelectedValue;

  String _displayValue(String value) =>
      (value.isEmpty || value == title) ? '' : value;

  /// Call from build() with the latest `selectedValue` from the parent.
  /// Replaces the old didUpdateWidget sync. Safe to call during build:
  /// it only mutates the TextEditingController, it does not call
  /// notifyListeners(), so it can't trigger a rebuild loop.
  void syncExternalValue(String selectedValue) {
    if (selectedValue == _lastSelectedValue) return;
    _lastSelectedValue = selectedValue;
    searchController.text = _displayValue(selectedValue);
  }

  void filterItems(List<String> allItems, String query) {
    filteredItems = allItems
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();
    _overlayEntry?.markNeedsBuild();
  }

  void open({
    required BuildContext context,
    required List<String> items,
    required double width,
    required double innerWidth,
    required String selectedValue,
    required void Function(String) onSelect,
  }) {
    if (_overlayEntry != null) return;

    filteredItems = List.from(items);

    final renderBox = context.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (overlayContext) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                searchController.text = _displayValue(selectedValue);
                close();
              },
              child: Container(color: Colors.transparent),
            ),
          ),
          Positioned(
            left: offset.dx,
            top: offset.dy + size.height + 6,
            width: width,
            child: Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              child: Container(
                padding:
                const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Select $title",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 250,
                      child: filteredItems.isEmpty
                          ? Center(
                        child: Text(
                          "No Data Found",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      )
                          : SingleChildScrollView(
                        child: Column(
                          children: filteredItems.map((item) {
                            return InkWell(
                              onTap: () {
                                onSelect(item);
                                _lastSelectedValue = item;
                                searchController.text =
                                    _displayValue(item);
                                close();
                              },
                              child: Container(
                                alignment: Alignment.centerLeft,
                                width: innerWidth,
                                height: 50,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8),
                                color: item == selectedValue
                                    ? const Color(0xFFF5F5F5)
                                    : Colors.white,
                                child: Text(
                                  item,
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    color: const Color(0xFF212936),
                                  ),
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

  void close() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    searchController.dispose();
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }
}

/// Public widget — stateless. All mutable state lives in
/// [_DropdownController], owned by an internal ChangeNotifierProvider,
/// which is why the overlay still gets cleaned up correctly even though
/// this class itself has no State object.
class CustomPopupDropdown extends StatelessWidget {
  final String title;
  final List<String> items;
  final String selectedValue;
  final double width;
  final double innerWidth;
  final bool isSearchable;
  final Function(String) onSelect;

  const CustomPopupDropdown({
    super.key,
    required this.title,
    required this.items,
    required this.selectedValue,
    required this.onSelect,
    required this.width,
    required this.innerWidth,
    this.isSearchable = false,
  });

  @override
  Widget build(BuildContext context) {
    print('rebuild--------');
    return ChangeNotifierProvider<_DropdownController>(
      // `create` only runs once per element, the first time this exact
      // slot in the tree is built — so this stays as stable as a State
      // object would, even though CustomPopupDropdown itself is stateless.
      create: (_) =>
          _DropdownController(initialValue: selectedValue, title: title),
      child: _CustomPopupDropdownView(
        title: title,
        items: items,
        selectedValue: selectedValue,
        width: width,
        innerWidth: innerWidth,
        isSearchable: isSearchable,
        onSelect: onSelect,
      ),
    );
  }
}

class _CustomPopupDropdownView extends StatelessWidget {
  final String title;
  final List<String> items;
  final String selectedValue;
  final double width;
  final double innerWidth;
  final bool isSearchable;
  final Function(String) onSelect;

  const _CustomPopupDropdownView({
    required this.title,
    required this.items,
    required this.selectedValue,
    required this.width,
    required this.innerWidth,
    required this.isSearchable,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<_DropdownController>();
    controller.syncExternalValue(selectedValue);

    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ],
    );

    if (isSearchable) {
      return Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.centerLeft,
        decoration: decoration,
        child: TextField(
          controller: controller.searchController,
          onTap: () => controller.open(
            context: context,
            items: items,
            width: width,
            innerWidth: innerWidth,
            selectedValue: selectedValue,
            onSelect: onSelect,
          ),
          onChanged: (value) => controller.filterItems(items, value),
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.black),
          decoration: InputDecoration(
            isCollapsed: true,
            hintText: "Search $title",
            border: InputBorder.none,
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => controller.open(
        context: context,
        items: items,
        width: width,
        innerWidth: innerWidth,
        selectedValue: selectedValue,
        onSelect: onSelect,
      ),
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.centerLeft,
        decoration: decoration,
        child: Row(
          children: [
            Expanded(
              child: Text(
                selectedValue.isEmpty ? "Select $title" : selectedValue,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: selectedValue.isEmpty ? Colors.black54 : Colors.black,
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down_rounded),
          ],
        ),
      ),
    );
  }
}
// class CustomPopupDropdown2 extends StatefulWidget {
//   final String title;
//   final List<Map<String, String>> items;
//   final Map<String, String>? selectedValue;
//   final double width;
//   final double innerWidth;
//   final Function(Map<String, String>) onSelect;
//
//   const CustomPopupDropdown2({
//     super.key,
//     required this.title,
//     required this.items,
//     required this.onSelect,
//     required this.width,
//     required this.innerWidth,
//     this.selectedValue,
//   });
//
//   @override
//   State<CustomPopupDropdown2> createState() => _CustomPopupDropdown2State();
// }
//
// class _CustomPopupDropdown2State extends State<CustomPopupDropdown2> {
//   OverlayEntry? _overlayEntry;
//
//   void showPopup() {
//     final RenderBox renderBox = context.findRenderObject() as RenderBox;
//     final Offset offset = renderBox.localToGlobal(Offset.zero);
//     final Size size = renderBox.size;
//
//     _overlayEntry = OverlayEntry(
//       builder: (context) => Stack(
//         children: [
//           // 🔹 Tap outside to close popup
//           Positioned.fill(
//             child: GestureDetector(
//               onTap: hidePopup,
//               behavior: HitTestBehavior.translucent,
//               child: Container(color: Colors.transparent),
//             ),
//           ),
//
//           // 🔹 Popup container
//           Positioned(
//             left: offset.dx,
//             top: offset.dy + size.height + 6,
//             width: widget.width,
//             child: Material(
//               elevation: 3,
//               borderRadius: BorderRadius.circular(16),
//               color: Colors.white,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   color: Colors.white,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // 🔹 Title
//                     Text(
//                       "Select ${widget.title}",
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w500,
//                         fontSize: 16,
//                         color: Colors.black54,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//
//                     // 🔹 Table header
//                     Container(
//                       color: const Color(0xFFDBF3FF),
//                       padding: const EdgeInsets.symmetric(vertical: 11.5, horizontal: 8),
//                       child: Row(
//                         children: [
//                           Expanded(
//                             flex: 1,
//                             child: Text(
//                               "EMP.ID",
//                               style: GoogleFonts.poppins(
//                                 fontSize: 14,
//                                 color: Colors.black87,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                           Expanded(
//                             flex: 2,
//                             child: Text(
//                               "Sales Executive",
//                               style: GoogleFonts.poppins(
//                                 fontSize: 14,
//                                 color: Colors.black87,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // 🔹 Scrollable area
//                     SizedBox(
//                       height: 250, // 👈 fixed height
//                       child: SingleChildScrollView(
//                         child: Column(
//                           children: widget.items.map((item) {
//                             final isSelected = widget.selectedValue != null &&
//                                 widget.selectedValue!['id'] != null &&
//                                 item['id'] != null &&
//                                 widget.selectedValue!['id'] == item['id'];
//                             return InkWell(
//                               onTap: () {
//                                 try {
//                                   if (item != null && item['id'] != null && item['name'] != null) {
//                                     if (widget.onSelect != null) {
//                                       widget.onSelect(item);
//                                     } else {
//                                       print("⚠️ widget.onSelect is null!");
//                                     }
//                                   } else {
//                                     print("⚠️ Null item or invalid fields: $item");
//                                   }
//                                 } catch (e, st) {
//                                   print("🚨 Error in onTap: $e\n$st");
//                                 }
//                                 hidePopup();
//                               },
//                               child: Container(
//                                 color: isSelected
//                                     ? const Color(0xFFF5F5F5)
//                                     : Colors.white,
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 8, vertical: 12),
//                                 child: Row(
//                                   children: [
//                                     Expanded(
//                                       flex: 1,
//                                       child: Text(
//                                         item['id'] ?? '',
//                                         style: GoogleFonts.inter(
//                                           color: Colors.black87,
//                                           fontSize: 15,
//                                         ),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 2,
//                                       child: Text(
//                                         item['name'] ?? '',
//                                         style: GoogleFonts.inter(
//                                           color: Colors.black87,
//                                           fontSize: 15,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//
//     Overlay.of(context).insert(_overlayEntry!);
//   }
//
//   void hidePopup() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: showPopup,
//       child: Container(
//         height: 40,
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         alignment: Alignment.centerLeft,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               blurRadius: 4,
//               offset: const Offset(0, 1),
//             ),
//           ],
//         ),
//         child: Text(
//           widget.selectedValue?['name'] ?? "Select ${widget.title}",
//           style: GoogleFonts.poppins(fontSize: 14),
//         ),
//       ),
//     );
//   }
// }
class CustomPopupDropdown2 extends StatefulWidget {
  final String title;
  final List<Map<String, dynamic>> items;
  final Map<String, dynamic>? selectedValue;
  final double width;
  final double innerWidth;
  final Function(Map<String, dynamic>) onSelect;
  final bool isSearchable;

  const CustomPopupDropdown2({
    super.key,
    required this.title,
    required this.items,
    required this.onSelect,
    required this.width,
    required this.innerWidth,
    this.selectedValue,
    this.isSearchable = true,
  });

  @override
  State<CustomPopupDropdown2> createState() => _CustomPopupDropdown2State();
}

class _CustomPopupDropdown2State extends State<CustomPopupDropdown2> {
  OverlayEntry? _overlayEntry;

  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> _filteredItems = [];
  Map<String, dynamic>? _localSelected;

  @override
  void initState() {
    super.initState();
    _filteredItems = List.from(widget.items);
    _localSelected = widget.selectedValue;
  }

  @override
  void didUpdateWidget(covariant CustomPopupDropdown2 oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedValue != widget.selectedValue) {
      _localSelected = widget.selectedValue;

      _searchController.text =
          widget.selectedValue?['name'] ?? '';
    }

    if (oldWidget.items != widget.items) {
      _filteredItems = List.from(widget.items);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    hidePopup();
    super.dispose();
  }

  void _filterItems(String value) {
    setState(() {
      _filteredItems = widget.items.where((item) {
        final id = item['id'] ?? '';
        final name = item['name'] ?? '';

        return id.toLowerCase().contains(value.toLowerCase()) ||
            name.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });

    _overlayEntry?.markNeedsBuild();
  }

  void showPopup() {
    if (_overlayEntry != null) return;

    _filteredItems = List.from(widget.items);

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          /// OUTSIDE TAP CLOSE
          Positioned.fill(
            child: GestureDetector(
              onTap: hidePopup,
              behavior: HitTestBehavior.translucent,
              child: Container(color: Colors.transparent),
            ),
          ),

          /// DROPDOWN
          Positioned(
            left: offset.dx,
            top: offset.dy + size.height + 6,
            width: widget.width,
            child: Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 16, horizontal: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// TITLE
                    Text(
                      "Select ${widget.title}",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 10),
                    /// HEADER
                    Container(
                      color: const Color(0xFFDBF3FF),
                      padding: const EdgeInsets.symmetric(
                          vertical: 11.5, horizontal: 8),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text(
                              "EMP.ID",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              "Name",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// LIST
                    SizedBox(
                      height: 250,
                      child: SingleChildScrollView(
                        child: Column(
                          children: _filteredItems.map((item) {
                            final isSelected =
                                _localSelected?['id'] != null &&
                                    item['id'] != null &&
                                    _localSelected!['id'] == item['id'];

                            return InkWell(
                              onTap: () {
                                final safeItem = {
                                  'id': item['id'] ?? '',
                                  'name': item['name'] ?? '',
                                };

                                setState(() {
                                  _localSelected = safeItem;
                                  _searchController.text =
                                      safeItem['name'] ?? '';
                                });

                                widget.onSelect(safeItem);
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
                                      child: Text(item['id'] ?? ''),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(item['name'] ?? ''),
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
    return widget.isSearchable
        ? Container(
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
          ),
        ],
      ),
          child: TextField(
                    controller: _searchController,
                    onTap: showPopup,
                    onChanged: _filterItems,
                    decoration: InputDecoration(
          isCollapsed: true,
          hintText: "Select ${widget.title}",
          border: InputBorder.none,
                    ),
                  ),
        )
        : GestureDetector(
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
            ),
          ],
                    ),
            child: Text(
                      _localSelected?['name'] ??
              "Select ${widget.title}",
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
