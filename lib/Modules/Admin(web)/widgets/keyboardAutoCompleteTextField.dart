

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
class KeyboardAutocompleteTextField extends StatefulWidget {
  final double? width;
  final TextStyle? titleStyle;
  final String title;
  final List<String> options;
  final String? initialValue;
  final String? hintText;
  final IconData? prefixIcon;
  final bool showTitle;
  final double dropdownHeight;
  final Widget Function(BuildContext, String, bool)? itemBuilder;
  final void Function(String)? onOptionSelected;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool autofocus;
  final TextEditingController? controller;

  const KeyboardAutocompleteTextField({
    Key? key,
    required this.options,
    this.width,
    this.showTitle = true,
    this.initialValue,
    this.hintText,
    this.prefixIcon,
    this.dropdownHeight = 200,
    this.itemBuilder,
    this.onOptionSelected,
    this.focusNode,
    this.nextFocusNode,
    this.autofocus = false,
    this.titleStyle,
    required this.title,
    this.controller,
  }) : super(key: key);

  @override
  State<KeyboardAutocompleteTextField> createState() =>
      _KeyboardAutocompleteTextFieldState();
}

class _KeyboardAutocompleteTextFieldState
    extends State<KeyboardAutocompleteTextField> {
  late FocusNode _focusNode;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  late TextEditingController _controller;

  List<String> _filteredOptions = [];
  int _selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _controller.addListener(_onTextChanged);
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _updateOverlay();
      } else {
        // Delay removing overlay to allow selection to complete
        Future.delayed(Duration(milliseconds: 200), () {
          if (!_focusNode.hasFocus) {
            _removeOverlay();
          }
        });
      }
    });

    if (widget.autofocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNode.requestFocus();
      });
    }
  }

  // void _onTextChanged() {
  //   final text = _controller.text.toLowerCase();
  //
  //   setState(() {
  //     if (text.isEmpty) {
  //       _filteredOptions = [];
  //     } else {
  //       _filteredOptions = widget.options
  //           .where((option) => option.toLowerCase().contains(text))
  //           .toList();
  //       _selectedIndex = -1;
  //     }
  //   });
  //
  //   if (_filteredOptions.isNotEmpty && _focusNode.hasFocus) {
  //     _updateOverlay();
  //   } else {
  //     _removeOverlay();
  //   }
  // }
  void _onTextChanged() {
    final text = _controller.text.toLowerCase();
    print("Text changed: '$text'");

    setState(() {
      if (text.isEmpty) {
        _filteredOptions = [];
      } else {
        _filteredOptions = widget.options
            .where((option) => option.toLowerCase().contains(text))
            .toList();
        _selectedIndex = -1;
      }
    });

    if (_filteredOptions.isNotEmpty && _focusNode.hasFocus) {
      _updateOverlay();
    } else {
      _removeOverlay();
    }
  }
  // This is the critical method that needs fixing
  // void _selectOption(int index) {
  //   if (index >= 0 && index < _filteredOptions.length) {
  //     final selectedOption = _filteredOptions[index];
  //
  //     // First, force-update the controller text directly
  //     _controller.text = selectedOption;
  //
  //     // Ensure the selection cursor is at the end
  //     _controller.selection = TextSelection.collapsed(offset: selectedOption.length);
  //
  //     // Remove overlay BEFORE calling onOptionSelected
  //     _removeOverlay();
  //
  //     // Important: Delay the callback to ensure the text update takes effect
  //     Future.microtask(() {
  //       // Call option selected callback
  //       if (widget.onOptionSelected != null) {
  //         widget.onOptionSelected!(selectedOption);
  //       }
  //
  //       // After a short delay, move to next focus if provided
  //       if (widget.nextFocusNode != null) {
  //         Future.delayed(Duration(milliseconds: 100), () {
  //           widget.nextFocusNode!.requestFocus();
  //         });
  //       }
  //     });
  //   }
  // }
  // Modify _selectOption method in _KeyboardAutocompleteTextFieldState
  void _selectOption(int index) {
    if (index >= 0 && index < _filteredOptions.length) {
      final selectedOption = _filteredOptions[index];

      print("DEBUG: Selecting option: $selectedOption");

      // IMPORTANT: Force a direct update to the controller
      // Use setState to ensure the widget rebuilds
      setState(() {
        // Clear the controller first to ensure it registers as a change
        _controller.clear();

        // Set the new text with a slight delay to ensure the clear happens first
        Future.microtask(() {
          _controller.value = TextEditingValue(
            text: selectedOption,
            selection: TextSelection.collapsed(offset: selectedOption.length),
          );

          print("DEBUG: Controller updated with: $selectedOption");
        });
      });

      // Close the dropdown
      _removeOverlay();

      // CRITICAL: Make sure the onOptionSelected callback is called AFTER
      // the controller has been updated
      Future.delayed(Duration(milliseconds: 50), () {
        if (widget.onOptionSelected != null) {
          widget.onOptionSelected!(selectedOption);
          print("DEBUG: Called onOptionSelected with: $selectedOption");
        }
      });

      // Reset the selected index
      _selectedIndex = -1;

      // Optionally move focus
      if (widget.nextFocusNode != null) {
        Future.delayed(Duration(milliseconds: 200), () {
          widget.nextFocusNode!.requestFocus();
        });
      }
    }
  }
  void _createOverlay() {
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: widget.width ?? MediaQuery.of(context).size.width - 32,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: const Offset(0, 60),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: widget.width ?? MediaQuery.of(context).size.width - 32,
              height: min(widget.dropdownHeight, _filteredOptions.length * 50.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: _filteredOptions.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedIndex;
                  final option = _filteredOptions[index];

                  if (widget.itemBuilder != null) {
                    return GestureDetector(
                      onTap: () => _selectOption(index),
                      child: widget.itemBuilder!(context, option, isSelected),
                    );
                  }

                  return InkWell(
                    onTap: () => _selectOption(index),
                    child: Container(
                      width: widget.width ??
                          MediaQuery.of(context).size.width - 32,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                      color: isSelected ? Colors.blue.withOpacity(0.1) : null,
                      child: Row(
                        children: [
                          Icon(
                            widget.prefixIcon ?? Icons.search,
                            color: isSelected ? Colors.blue : Colors.grey,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              option,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isSelected ? Colors.blue : Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _updateOverlay() {
    if (_overlayEntry == null) {
      _createOverlay();
    } else {
      _overlayEntry?.markNeedsBuild();
    }
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _removeOverlay();
    _controller.removeListener(_onTextChanged);
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }
  @override
  void didUpdateWidget(KeyboardAutocompleteTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Handle the case where the controller is changed externally
    if (widget.controller != null && widget.controller != _controller) {
      _controller.removeListener(_onTextChanged);
      _controller = widget.controller!;
      _controller.addListener(_onTextChanged);
    }

    // Reset selection when options change
    if (!listEquals(oldWidget.options, widget.options)) {
      setState(() {
        _filteredOptions = [];
        _selectedIndex = -1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: Focus(
        onKey: (FocusNode node, RawKeyEvent event) {
          if (event is RawKeyDownEvent && _overlayEntry != null) {
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              setState(() {
                _selectedIndex = (_selectedIndex + 1) % _filteredOptions.length;
                _updateOverlay();
              });
              return KeyEventResult.handled;
            } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              setState(() {
                _selectedIndex = _selectedIndex <= 0
                    ? _filteredOptions.length - 1
                    : _selectedIndex - 1;
                _updateOverlay();
              });
              return KeyEventResult.handled;
            } else if (event.logicalKey == LogicalKeyboardKey.enter ||
                event.logicalKey == LogicalKeyboardKey.numpadEnter) {
              if (_selectedIndex >= 0) {
                _selectOption(_selectedIndex);
              } else if (_filteredOptions.isNotEmpty) {
                _selectOption(0);
              }
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.showTitle)
              Text(
                "  ${widget.title}",
                style: widget.titleStyle ??
                    GoogleFonts.poppins(
                      textStyle: TextStyle(
                        color: grey5454,
                        fontSize: font13,
                        fontWeight: wt400,
                      ),
                    ),
              ),
            Container(
              width: widget.width ?? MediaQuery.of(context).size.width - 32,
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(12)),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: widget.autofocus,
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  prefixIcon: widget.prefixIcon != null
                      ? Icon(widget.prefixIcon)
                      : null,
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      _removeOverlay();
                    },
                  )
                      : null,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 16.0,
                    horizontal: 16.0,
                  ),
                ),
                onSubmitted: (value) {
                  if (_selectedIndex >= 0) {
                    _selectOption(_selectedIndex);
                  } else if (_filteredOptions.isNotEmpty) {
                    _selectOption(0);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
///1
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';

// class KeyboardAutocompleteTextField extends StatefulWidget {
//   final double? width;
//   final TextStyle? titleStyle;
//   final String title;
//   final List<String> options;
//   final String? initialValue;
//   final String? hintText;
//   final IconData? prefixIcon;
//   final bool showTitle;
//   final double dropdownHeight;
//   final Widget Function(BuildContext, String, bool)? itemBuilder;
//   final void Function(String)? onOptionSelected;
//   final FocusNode? focusNode;
//   final FocusNode? nextFocusNode;
//   final bool autofocus;
//   // final TextEditingController controller;
//
//   const KeyboardAutocompleteTextField({
//     Key? key,
//     required this.options,
//     this.width,
//     this.showTitle = true,
//     this.initialValue,
//     this.hintText,
//     this.prefixIcon,
//     this.dropdownHeight = 200,
//     this.itemBuilder,
//     this.onOptionSelected,
//     this.focusNode,
//     this.nextFocusNode,
//     this.autofocus = false,
//     this.titleStyle,
//     required this.title, //required this.controller,
//   }) : super(key: key);
//
//   @override
//   State<KeyboardAutocompleteTextField> createState() =>
//       _KeyboardAutocompleteTextFieldState();
// }
//
// class _KeyboardAutocompleteTextFieldState
//     extends State<KeyboardAutocompleteTextField> {
//   late FocusNode _focusNode;
//   final LayerLink _layerLink = LayerLink();
//   OverlayEntry? _overlayEntry;
//   late TextEditingController controller;
//
//   List<String> _filteredOptions = [];
//   int _selectedIndex = -1;
//
//   @override
//   void initState() {
//     super.initState();
//     controller = TextEditingController(text: widget.initialValue);
//     controller.addListener(_onTextChanged);
//     _focusNode = widget.focusNode ?? FocusNode();
//     _focusNode.addListener(() {
//       if (_focusNode.hasFocus) {
//         _updateOverlay();
//       } else {
//         _removeOverlay();
//       }
//     });
//
//     // Set autofocus when the widget is first built
//     if (widget.autofocus) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _focusNode.requestFocus();
//       });
//     }
//   }
//
//   void _onTextChanged() {
//     final text = controller.text.toLowerCase();
//
//     if (text.isEmpty) {
//       _filteredOptions = [];
//       _removeOverlay();
//     } else {
//       _filteredOptions = widget.options
//           .where((option) => option.toLowerCase().contains(text))
//           .toList();
//       _selectedIndex = -1;
//
//       if (_filteredOptions.isNotEmpty) {
//         _updateOverlay();
//       } else {
//         _removeOverlay();
//       }
//     }
//   }
//
//   void _selectOption(int index) {
//     if (index >= 0 && index < _filteredOptions.length) {
//       final selectedOption = _filteredOptions[index];
//       controller.text = selectedOption;
//       controller.selection = TextSelection.fromPosition(
//         TextPosition(offset: controller.text.length),
//       );
//       _removeOverlay();
//       _selectedIndex = -1;
//
//       // Notify parent about selection
//       if (widget.onOptionSelected != null) {
//         widget.onOptionSelected!(selectedOption);
//       }
//
//       // Move focus to the next field if provided
//       if (widget.nextFocusNode != null) {
//         widget.nextFocusNode!.requestFocus();
//       }
//     }
//   }
//
//   void _createOverlay() {
//     _overlayEntry = OverlayEntry(
//       builder: (context) => Positioned(
//         width: widget.width ?? MediaQuery.of(context).size.width - 32,
//         child: CompositedTransformFollower(
//           link: _layerLink,
//           showWhenUnlinked: false,
//           offset: const Offset(0, 60),
//           child: Material(
//             elevation: 4,
//             borderRadius: BorderRadius.circular(12),
//             child: Container(
//               width: widget.width ?? MediaQuery.of(context).size.width - 32,
//               height: widget.dropdownHeight,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.1),
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: ListView.builder(
//                 padding: EdgeInsets.zero,
//                 shrinkWrap: true,
//                 itemCount: _filteredOptions.length,
//                 itemBuilder: (context, index) {
//                   final isSelected = index == _selectedIndex;
//                   final option = _filteredOptions[index];
//
//                   if (widget.itemBuilder != null) {
//                     return InkWell(
//                       onTap: () => _selectOption(index),
//                       child: widget.itemBuilder!(context, option, isSelected),
//                     );
//                   }
//
//                   return InkWell(
//                     onTap: () => _selectOption(index),
//                     child: Container(
//                       width: widget.width ??
//                           MediaQuery.of(context).size.width - 32,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16.0,
//                         vertical: 12.0,
//                       ),
//                       color: isSelected ? Colors.blue.withOpacity(0.1) : null,
//                       child: Row(
//                         children: [
//                           Icon(
//                             widget.prefixIcon ?? Icons.search,
//                             color: isSelected ? Colors.blue : Colors.grey,
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Text(
//                               option,
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: isSelected
//                                     ? FontWeight.bold
//                                     : FontWeight.normal,
//                                 color: isSelected ? Colors.blue : Colors.black,
//                               ),
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//
//     Overlay.of(context).insert(_overlayEntry!);
//   }
//
//   void _updateOverlay() {
//     if (_overlayEntry == null) {
//       _createOverlay();
//     } else {
//       _overlayEntry?.markNeedsBuild();
//     }
//   }
//
//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }
//
//   @override
//   void dispose() {
//     _removeOverlay();
//     controller.removeListener(_onTextChanged);
//     controller.dispose();
//     // Only dispose the focus node if we created it internally
//     if (widget.focusNode == null) {
//       _focusNode.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return CompositedTransformTarget(
//       link: _layerLink,
//       child: KeyboardListener(
//         focusNode: FocusNode(),
//         onKeyEvent: (KeyEvent event) {
//           if (event is KeyDownEvent && _overlayEntry != null) {
//             if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
//               setState(() {
//                 _selectedIndex = (_selectedIndex + 1) % _filteredOptions.length;
//                 _updateOverlay();
//               });
//             } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
//               setState(() {
//                 _selectedIndex = _selectedIndex <= 0
//                     ? _filteredOptions.length - 1
//                     : _selectedIndex - 1;
//                 _updateOverlay();
//               });
//             } else if (event.logicalKey == LogicalKeyboardKey.enter ||
//                 event.logicalKey == LogicalKeyboardKey.numpadEnter) {
//               if (_selectedIndex >= 0) {
//                 _selectOption(_selectedIndex);
//               } else if (_filteredOptions.isNotEmpty) {
//                 _selectOption(0);
//               }
//             }
//           }
//         },
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (widget.showTitle)
//               Text(
//                 "  ${widget.title}",
//                 style: widget.titleStyle ??
//                     GoogleFonts.poppins(
//                       textStyle: TextStyle(
//                         color: grey5454,
//                         fontSize: font13,
//                         fontWeight: wt400,
//                       ),
//                     ),
//               ),
//             Container(
//               width: widget.width ?? MediaQuery.of(context).size.width - 32,
//               decoration: BoxDecoration(
//                   color: whiteFFFF, borderRadius: BorderRadius.circular(12)),
//               child: TextField(
//                 controller: controller,
//                 focusNode: _focusNode,
//                 autofocus: widget.autofocus,
//                 decoration: InputDecoration(
//                   hintText: widget.hintText,
//                   prefixIcon: widget.prefixIcon != null
//                       ? Icon(widget.prefixIcon)
//                       : null,
//                   suffixIcon: controller.text.isNotEmpty
//                       ? IconButton(
//                           icon: const Icon(Icons.clear),
//                           onPressed: () {
//                             controller.clear();
//                             _removeOverlay();
//                           },
//                         )
//                       : null,
//                   border: OutlineInputBorder(
//                     borderSide: BorderSide.none,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   // filled: true,
//                   // fillColor: Colors.white,
//                   contentPadding: const EdgeInsets.symmetric(
//                     vertical: 16.0,
//                     horizontal: 16.0,
//                   ),
//                 ),
//                 onSubmitted: (value) {
//                   if (_selectedIndex >= 0) {
//                     _selectOption(_selectedIndex);
//                   } else if (_filteredOptions.isNotEmpty) {
//                     _selectOption(0);
//                   }
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }