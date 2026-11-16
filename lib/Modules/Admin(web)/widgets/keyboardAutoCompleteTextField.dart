import 'dart:math';

import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';


import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../Sales Executive/models/buildingModel.dart';
import '../../Store Operator/modals/staffDetails.dart';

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
  final TextStyle? hintStyle;
  final bool showOptionsWhenEmpty;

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
    this.hintStyle,
    this.showOptionsWhenEmpty = false,
  }) : super(key: key);

  @override
  State<KeyboardAutocompleteTextField> createState() => _KeyboardAutocompleteTextFieldState();
}
class KeyboardAutocompleteTextFieldForRoute extends StatefulWidget {
  final double? width;
  final TextStyle? titleStyle;
  final String title;
  final List<RouteModel> options;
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
  final TextStyle? hintStyle;

  const KeyboardAutocompleteTextFieldForRoute({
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
    this.hintStyle,
  }) : super(key: key);

  @override
  State<KeyboardAutocompleteTextFieldForRoute> createState() => _KeyboardAutocompleteTextFieldForRouteState();
}

class _KeyboardAutocompleteTextFieldForRouteState extends State<KeyboardAutocompleteTextFieldForRoute> {
  late FocusNode _focusNode;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  late TextEditingController _controller;

  List<RouteModel> _filteredOptions = [];
  int _selectedIndex = -1;
  RouteModel? _lastSelectedOption;

  KeyEventResult _handleKeyEvent(FocusNode node, RawKeyEvent event) {
    if (event is RawKeyDownEvent && _overlayEntry != null && _filteredOptions.isNotEmpty) {
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        setState(() {
          _selectedIndex = (_selectedIndex + 1) % _filteredOptions.length;
          _updateOverlay();
        });
        return KeyEventResult.handled;
      }
      else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        setState(() {
          _selectedIndex = _selectedIndex <= 0
              ? _filteredOptions.length - 1
              : _selectedIndex - 1;
          _updateOverlay();
        });
        return KeyEventResult.handled;
      }
      else if (event.logicalKey == LogicalKeyboardKey.enter ||
          event.logicalKey == LogicalKeyboardKey.numpadEnter) {
        if (_selectedIndex >= 0 && _filteredOptions.isNotEmpty) {
          _selectOption(_selectedIndex);
        } else if (_filteredOptions.isNotEmpty) {
          _selectOption(0);
        }
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _controller.addListener(_onTextChanged);
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.onKey = _handleKeyEvent;
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _updateOverlay();
      } else {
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

  void _onTextChanged() {
    final text = _controller.text.toLowerCase();
    print("Text changed: '$text'");

    if (_lastSelectedOption != null && text == _lastSelectedOption.toString().toLowerCase()) {
      _removeOverlay();
      return;
    }

    _lastSelectedOption = null;

    setState(() {
      if (text.isEmpty) {
        _filteredOptions = List.from(widget.options);
        _selectedIndex = -1;
      } else {
        _filteredOptions = widget.options
            .where((option) => option.toString().toLowerCase().contains(text))
            .toList();
        _selectedIndex = -1;
      }
    });

    if (_focusNode.hasFocus) {
      _updateOverlay();
    } else {
      _removeOverlay();
    }
  }

  void _selectOption(int index) {
    if (index >= 0 && index < _filteredOptions.length) {
      final selectedOption = _filteredOptions[index];

      print("DEBUG: Selecting option: $selectedOption");
      _lastSelectedOption = selectedOption;

      _controller.removeListener(_onTextChanged);
      setState(() {
        _controller.clear();
        _controller.value = TextEditingValue(
          text: selectedOption.toString(),
          selection: TextSelection.collapsed(offset: selectedOption.toString().length),
        );
      });
      _controller.addListener(_onTextChanged);

      _removeOverlay();

      if (widget.onOptionSelected != null) {
        widget.onOptionSelected!(selectedOption.toString());
        print("DEBUG: Called onOptionSelected with: ${selectedOption.toString()}");
      }

      _selectedIndex = -1;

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
              height: _filteredOptions.isEmpty
                  ? 50.0
                  : min(widget.dropdownHeight, _filteredOptions.length * 50.0),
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
              child: _filteredOptions.isEmpty
                  ? const Center(
                child: Text(
                  'No data found',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              )
                  : ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: _filteredOptions.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedIndex;
                  final option = _filteredOptions[index];

                  if (widget.itemBuilder != null) {
                    return GestureDetector(
                      onTap: () => _selectOption(index),
                      child: widget.itemBuilder!(context, option.toString(), isSelected),
                    );
                  }

                  return InkWell(
                    onTap: () => _selectOption(index),
                    child: Container(
                      width: widget.width ?? MediaQuery.of(context).size.width - 32,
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
                              option.toString(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  @override
  void dispose() {
    _removeOverlay();
    _focusNode.onKey = null;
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
  void didUpdateWidget(KeyboardAutocompleteTextFieldForRoute oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.controller != null && widget.controller != _controller) {
      _controller.removeListener(_onTextChanged);
      _controller = widget.controller!;
      _controller.addListener(_onTextChanged);
    }

    if (widget.focusNode != null && widget.focusNode != _focusNode) {
      _focusNode.onKey = null;
      _focusNode = widget.focusNode!;
      _focusNode.onKey = _handleKeyEvent;
    }

    if (!listEquals(oldWidget.options, widget.options)) {
      _filteredOptions = List.from(widget.options);
      _selectedIndex = -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      onTapOutside: (event) {
        _focusNode.unfocus();
      },
      child: CompositedTransformTarget(
        link: _layerLink,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.showTitle)
              Text(
                "  ${widget.title}",
                style: widget.titleStyle ??
                    GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
              ),
            Container(
              width: widget.width ?? MediaQuery.of(context).size.width - 32,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: widget.autofocus,
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: widget.hintStyle,
                  prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _focusNode.unfocus();
                      setState(() {
                        _controller.clear();
                        _filteredOptions = List.from(widget.options);
                        _selectedIndex = -1;
                      });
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
                  if (_selectedIndex >= 0 && _filteredOptions.isNotEmpty) {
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

class _KeyboardAutocompleteTextFieldState extends State<KeyboardAutocompleteTextField> {
  late FocusNode _focusNode;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  late TextEditingController _controller;

  List<String> _filteredOptions = [];
  int _selectedIndex = -1;
  bool _hasTyped=false;
  String? _lastSelectedOption;

  KeyEventResult _handleKeyEvent(FocusNode node, RawKeyEvent event) {
    if (event is RawKeyDownEvent && _overlayEntry != null && _filteredOptions.isNotEmpty) {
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
        print("DEBUG: Enter pressed in _handleKeyEvent, selectedIndex: $_selectedIndex");
        if (_selectedIndex >= 0 && _filteredOptions.isNotEmpty) {
          _selectOption(_selectedIndex);
        } else if (_filteredOptions.isNotEmpty) {
          _selectOption(0);
        }
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _controller.addListener(_onTextChanged);
    if (widget.showOptionsWhenEmpty) {
      _filteredOptions = List.from(widget.options);
    }
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.onKey = _handleKeyEvent;
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _updateOverlay();
      } else {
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

  void _onTextChanged() {
    final text = _controller.text.toLowerCase();
    print("Text changed: '$text'");

    if (_lastSelectedOption != null && text == _lastSelectedOption!.toLowerCase()) {
      _removeOverlay();
      return;
    }

    _lastSelectedOption = null;

    setState(() {
      _hasTyped = text.isNotEmpty;
      if (text.isEmpty) {
        _filteredOptions = widget.showOptionsWhenEmpty ? List.from(widget.options) : [];
        _selectedIndex = -1;
      } else {
        _filteredOptions = widget.options
            .where((option) => option.toLowerCase().contains(text))
            .toList();
        _selectedIndex = -1;
      }
    });

    if (_focusNode.hasFocus && (_hasTyped || widget.showOptionsWhenEmpty)) {
      _updateOverlay();
    } else {
      _removeOverlay();
    }
  }

  void _updateOverlay() {
    if ((_hasTyped || widget.showOptionsWhenEmpty) && (_filteredOptions.isNotEmpty || _controller.text.isNotEmpty || widget.showOptionsWhenEmpty)) {
      if (_overlayEntry == null) {
        _createOverlay();
      } else {
        _overlayEntry?.markNeedsBuild();
      }
    } else {
      _removeOverlay();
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
              height: _filteredOptions.isEmpty
                  ? 50.0
                  : min(widget.dropdownHeight, _filteredOptions.length * 50.0),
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
              child: _filteredOptions.isEmpty && _hasTyped
                  ? const Center(
                      child: Text(
                        'No data found',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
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
                            width: widget.width ?? MediaQuery.of(context).size.width - 32,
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
                                    option.toString(),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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

  void _selectOption(int index) {
    if (index >= 0 && index < _filteredOptions.length) {
      final selectedOption = _filteredOptions[index];

      print("DEBUG: Selecting option: $selectedOption");
      _lastSelectedOption = selectedOption;

      _controller.removeListener(_onTextChanged);
      setState(() {
        _controller.clear();
        _controller.value = TextEditingValue(
          text: selectedOption,
          selection: TextSelection.collapsed(offset: selectedOption.length),
        );
      });
      _controller.addListener(_onTextChanged);

      _removeOverlay();

      if (widget.onOptionSelected != null) {
        widget.onOptionSelected!(selectedOption);
        print("DEBUG: Called onOptionSelected with: $selectedOption");
      }

      _selectedIndex = -1;

      if (widget.nextFocusNode != null) {
        Future.delayed(Duration(milliseconds: 200), () {
          widget.nextFocusNode!.requestFocus();
        });
      }
    }
  }


  void _removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  @override
  void dispose() {
    _removeOverlay();
    _focusNode.onKey = null;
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

    if (widget.controller != null && widget.controller != _controller) {
      _controller.removeListener(_onTextChanged);
      _controller = widget.controller!;
      _controller.addListener(_onTextChanged);
    }

    if (widget.focusNode != null && widget.focusNode != _focusNode) {
      _focusNode.onKey = null;
      _focusNode = widget.focusNode!;
      _focusNode.onKey = _handleKeyEvent;
    }

    if (!listEquals(oldWidget.options, widget.options)) {
      _filteredOptions = widget.showOptionsWhenEmpty ? List.from(widget.options) : [];
      _selectedIndex = -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      onTapOutside: (event) {
        _focusNode.unfocus();
      },
      child: CompositedTransformTarget(
        link: _layerLink,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.showTitle)
              Text(
                "  ${widget.title}",
                style: widget.titleStyle ??
                    GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        color: Colors.grey, // Replaced grey5454
                        fontSize: 13, // Replaced font13
                        fontWeight: FontWeight.w400, // Replaced wt400
                      ),
                    ),
              ),
            Container(
              width: widget.width ?? MediaQuery.of(context).size.width - 32,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.white, // Replaced whiteFFFF
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: widget.autofocus,
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: widget.hintStyle,
                  prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _focusNode.unfocus();
                      setState(() {
                        _controller.clear();
                        _filteredOptions = [];
                        _selectedIndex = -1;
                      });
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
                  if (_selectedIndex >= 0 && _filteredOptions.isNotEmpty) {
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
// ///1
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

//   @override
//   State<KeyboardAutocompleteTextField> createState() =>
//       _KeyboardAutocompleteTextFieldState();
// }

// class _KeyboardAutocompleteTextFieldState
//     extends State<KeyboardAutocompleteTextField> {
//   late FocusNode _focusNode;
//   final LayerLink _layerLink = LayerLink();
//   OverlayEntry? _overlayEntry;
//   late TextEditingController controller;

//   List<String> _filteredOptions = [];
//   int _selectedIndex = -1;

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

//     // Set autofocus when the widget is first built
//     if (widget.autofocus) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _focusNode.requestFocus();
//       });
//     }
//   }

//   void _onTextChanged() {
//     final text = controller.text.toLowerCase();

//     if (text.isEmpty) {
//       _filteredOptions = [];
//       _removeOverlay();
//     } else {
//       _filteredOptions = widget.options
//           .where((option) => option.toLowerCase().contains(text))
//           .toList();
//       _selectedIndex = -1;

//       if (_filteredOptions.isNotEmpty) {
//         _updateOverlay();
//       } else {
//         _removeOverlay();
//       }
//     }
//   }

//   void _selectOption(int index) {
//     if (index >= 0 && index < _filteredOptions.length) {
//       final selectedOption = _filteredOptions[index];
//       controller.text = selectedOption;
//       controller.selection = TextSelection.fromPosition(
//         TextPosition(offset: controller.text.length),
//       );
//       _removeOverlay();
//       _selectedIndex = -1;

//       // Notify parent about selection
//       if (widget.onOptionSelected != null) {
//         widget.onOptionSelected!(selectedOption);
//       }

//       // Move focus to the next field if provided
//       if (widget.nextFocusNode != null) {
//         widget.nextFocusNode!.requestFocus();
//       }
//     }
//   }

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

//                   if (widget.itemBuilder != null) {
//                     return InkWell(
//                       onTap: () => _selectOption(index),
//                       child: widget.itemBuilder!(context, option, isSelected),
//                     );
//                   }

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

//     Overlay.of(context).insert(_overlayEntry!);
//   }

//   void _updateOverlay() {
//     if (_overlayEntry == null) {
//       _createOverlay();
//     } else {
//       _overlayEntry?.markNeedsBuild();
//     }
//   }

//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }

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
class KeyboardAutocompleteTextFieldNew extends StatefulWidget {
  final List<String> options;
  final void Function(String)? onOptionSelected;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final FocusNode? nextFocusNode;
  final VoidCallback? onTap;
  final bool enabled;
  final Color? backgroundColor;

  const KeyboardAutocompleteTextFieldNew({
    Key? key,
    required this.options,
    this.onOptionSelected,
    this.controller,
    this.hint,
    this.focusNode,
    this.nextFocusNode,
    this.onTap,
    this.enabled = true, // D
    this.backgroundColor,
  }) : super(key: key);

  @override
  _KeyboardAutocompleteTextFieldNewState createState() =>
      _KeyboardAutocompleteTextFieldNewState();
}
// class KeyboardAutocompleteTextFieldNewForRoute extends StatefulWidget {
//   final List<RouteModel> options;
//   final void Function(String)? onOptionSelected;
//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final String? hint;
//   final FocusNode? nextFocusNode;
//   final VoidCallback? onTap;
//   final bool enabled;
//
//   const KeyboardAutocompleteTextFieldNewForRoute({
//     Key? key,
//     required this.options,
//     this.onOptionSelected,
//     this.controller,
//     this.hint,
//     this.focusNode,
//     this.nextFocusNode,
//     this.onTap,
//     this.enabled = true, // D
//   }) : super(key: key);
//
//   @override
//   _KeyboardAutocompleteTextFieldNewState createState() =>
//       _KeyboardAutocompleteTextFieldNewState();
// }

class _KeyboardAutocompleteTextFieldNewState extends State<KeyboardAutocompleteTextFieldNew> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isDropdownOpen = false;
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();
  List<String> _filteredOptions = [];


  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();

    _controller.addListener(_filterOptions);
    _focusNode.addListener(_handleFocusChange);
    _filteredOptions = List.from(widget.options);
    print(widget.options.toString()+" sdasdasdassssssssssss");
  }

  @override
  void didUpdateWidget(covariant KeyboardAutocompleteTextFieldNew oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options != widget.options || oldWidget.controller != widget.controller) {
      if (oldWidget.controller != widget.controller) {
        oldWidget.controller?.removeListener(_filterOptions);
        _controller = widget.controller ?? TextEditingController();
        _controller.addListener(_filterOptions);
      }
      _filterOptions(updateState: false);
    }
  }

  void _handleFocusChange() {
    if (mounted) {
      print("focus changeddddddddddddddd ${_focusNode.hasFocus}");
      if (_focusNode.hasFocus) {
        setState(() {
          _isDropdownOpen = true;
          _filteredOptions.clear();
          Future.delayed(const Duration(milliseconds: 200), (){
            _filterOptions();
          });
        });
      } else {
        Future.delayed(const Duration(milliseconds: 250), () {
          if (mounted && !_focusNode.hasFocus) {
            setState(() {
              _isDropdownOpen = false;
            });
          }
        });
      }
    }
  }

  void _filterOptions({bool updateState = true}) {
    void apply() {
      if (_controller.text.isEmpty) {
        _filteredOptions = List.from(widget.options);
      } else {
        _filteredOptions = widget.options
            .where((option) =>
            option.toLowerCase().contains(_controller.text.toLowerCase()))
            .toList();
      }
      _selectedIndex = 0;
    }

    if (updateState && mounted) {
      setState(apply);
    } else {
      apply();
    }
  }

  void _scrollToIndex(int index) {
    final itemHeight = 56.0;
    final targetOffset = index * itemHeight;
    final viewportHeight = _scrollController.position.viewportDimension;

    double scrollOffset =
        targetOffset - (viewportHeight / 2) + (itemHeight / 2);

    scrollOffset = scrollOffset.clamp(
        _scrollController.position.minScrollExtent,
        _scrollController.position.maxScrollExtent);

    _scrollController.animateTo(
      scrollOffset,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  void _selectOptions(String vendor) {
    if (mounted) {
      setState(() {
        _controller.text = vendor;
        _isDropdownOpen = false;
        _focusNode.unfocus();

        if (widget.onOptionSelected != null) {
          widget.onOptionSelected!(vendor);
        }

        // Move to next focus node if provided
        if (widget.nextFocusNode != null) {
          widget.nextFocusNode!.requestFocus();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    print("location widget build called $_filteredOptions");
    print(widget.options);
    // if(_focusNode.hasFocus) {
    //   _filterOptions();
    // }
    return Column(
      children: [
        KeyboardListener(
          focusNode: FocusNode(),
          onKeyEvent: (event) {
            if (!_isDropdownOpen) return;

            if (event is KeyDownEvent) {
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                if (mounted) {
                  setState(() {
                    _selectedIndex =
                        (_selectedIndex + 1) % _filteredOptions.length;
                    _scrollToIndex(_selectedIndex);
                  });
                }
              } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                if (mounted) {
                  setState(() {
                    _selectedIndex = (_selectedIndex - 1 + _filteredOptions.length) %
                        _filteredOptions.length;
                    _scrollToIndex(_selectedIndex);
                  });
                }
              } else if (event.logicalKey == LogicalKeyboardKey.enter) {
                print("Selected optionnnnnnnnnn by enter: ${_filteredOptions[_selectedIndex]}");
                if (_filteredOptions.isNotEmpty) {
                  _selectOptions(_filteredOptions[_selectedIndex]);
                }
              } else if (event.logicalKey == LogicalKeyboardKey.escape) {
                if (mounted) {
                  setState(() {
                    _isDropdownOpen = false;
                    _focusNode.unfocus();
                  });
                }
              }
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: widget.backgroundColor??Colors.white,
              borderRadius: BorderRadius.circular(12.0),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.grey.withOpacity(0.1),
              //     spreadRadius: 1,
              //     blurRadius: 2,
              //     offset: const Offset(0, 1),
              //   ),
              // ],
            ),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  decoration: InputDecoration(

                    hintText: widget.hint,
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[400],
                      fontFamily: 'Google Poppins',
                    ),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isDropdownOpen
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        if (mounted) {
                          setState(() {
                            _isDropdownOpen = !_isDropdownOpen;
                            if (_isDropdownOpen) {
                              _focusNode.requestFocus();
                            } else {
                              _focusNode.unfocus();
                            }
                          });
                        }
                        if (_isDropdownOpen && widget.onTap != null) {
                          widget.onTap!();
                        }
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16.0, horizontal: 16.0),
                  ),
                  onTap: () {
                    if (mounted) {
                      setState(() {
                        _isDropdownOpen = true;
                      });
                    }
                    if (widget.onTap != null) {
                      widget.onTap!();
                    }
                  },

                ),
                if (_isDropdownOpen)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    child: _filteredOptions.isEmpty
                        ? const ListTile(
                      title: Text(
                        'No data found',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                        : ListView.builder(
                      controller: _scrollController,
                      itemCount: _filteredOptions.length,
                      itemBuilder: (context, index) {
                        return Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () =>
                                _selectOptions(_filteredOptions[index]),
                            child: ListTile(
                              title: Text(
                                _filteredOptions[index],
                                style: TextStyle(
                                  color: index == _selectedIndex
                                      ? Colors.black87
                                      : Colors.black87,
                                  fontWeight: index == _selectedIndex
                                      ? FontWeight.normal
                                      : FontWeight.normal,
                                ),
                              ),
                              tileColor: index == _selectedIndex
                                  ? Colors.blue.withOpacity(0.3)
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    // Remove listeners to prevent setState calls after disposal
    _controller.removeListener(_filterOptions);
    _focusNode.removeListener(_handleFocusChange);

    // Dispose resources
    _scrollController.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }
}

///old route text field
class KeyboardAutocompleteTextFieldNewForRoute extends StatefulWidget {
  final List<RouteModel> options;
  final void Function(RouteModel)? onOptionSelected;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final FocusNode? nextFocusNode;
  final VoidCallback? onTap;
  final bool enabled;
  final Color? backgroundColor;

  const KeyboardAutocompleteTextFieldNewForRoute({
    Key? key,
    required this.options,
    this.onOptionSelected,
    this.controller,
    this.hint,
    this.focusNode,
    this.nextFocusNode,
    this.onTap,
    this.enabled = true,
    this.backgroundColor,
  }) : super(key: key);

  @override
  _KeyboardAutocompleteTextFieldNewForRouteState createState() =>
      _KeyboardAutocompleteTextFieldNewForRouteState();
}

class _KeyboardAutocompleteTextFieldNewForRouteState
    extends State<KeyboardAutocompleteTextFieldNewForRoute> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isDropdownOpen = false;
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();
  List<RouteModel> _filteredOptionsRoute = [];

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();

    _controller.addListener(_filterOptions);
    _focusNode.addListener(_handleFocusChange);
    _filteredOptionsRoute = List.from(widget.options);
    print("initState called");
    print("widget.options length: ${widget.options.length}");
    print("_filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
    if (widget.options.isEmpty) {
      print("Warning: widget.options is empty!");
    }
  }

  @override
  void didUpdateWidget(covariant KeyboardAutocompleteTextFieldNewForRoute oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options != widget.options || oldWidget.controller != widget.controller) {
      if (oldWidget.controller != widget.controller) {
        oldWidget.controller?.removeListener(_filterOptions);
        _controller = widget.controller ?? TextEditingController();
        _controller.addListener(_filterOptions);
      }
      _filterOptions(updateState: false);
    }
  }

  void _handleFocusChange() {
    if (mounted) {
      if (_focusNode.hasFocus) {
        setState(() {
          _isDropdownOpen = true;
        });
      } else {
        Future.delayed(const Duration(milliseconds: 250), () {
          if (mounted && !_focusNode.hasFocus) {
            setState(() {
              _isDropdownOpen = false;
            });
          }
        });
      }
    }
  }

  void _filterOptions({bool updateState = true}) {
    void apply() {
      if (_controller.text.isEmpty) {
        _filteredOptionsRoute = List.from(widget.options);
        print("Empty text, _filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
      } else {
        _filteredOptionsRoute = widget.options
            .where((option) => option.routeNo
            .toLowerCase()
            .contains(_controller.text.toLowerCase()))
            .toList();
        print("Filtered text: ${_controller.text}, _filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
      }
      _selectedIndex = 0;
    }

    if (updateState && mounted) {
      setState(apply);
    } else {
      apply();
    }
  }

  void _scrollToIndex(int index) {
    final itemHeight = 56.0;
    final targetOffset = index * itemHeight;
    final viewportHeight = _scrollController.position.viewportDimension;

    double scrollOffset =
        targetOffset - (viewportHeight / 2) + (itemHeight / 2);

    scrollOffset = scrollOffset.clamp(
        _scrollController.position.minScrollExtent,
        _scrollController.position.maxScrollExtent);

    _scrollController.animateTo(
      scrollOffset,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  void _selectOptions(RouteModel vendor) {
    print(vendor.routeName);
    print("vendorvendorfffffffffffffffffffffffffffffffffff");
    if (mounted) {
      setState(()  {
        _controller.text = vendor.routeNo; // Use routeNo for display
        _isDropdownOpen = false;
        _focusNode.unfocus();

        if (widget.onOptionSelected != null) {
           widget.onOptionSelected!(vendor); // Pass the RouteModel object
        }


        if (widget.nextFocusNode != null) {
          Future.delayed(const Duration(milliseconds: 500), (){
            print("hjhjdsgsdfiyoaisodf");
            widget.nextFocusNode!.requestFocus();
          });

        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    CustomerCareWebMainProvider custPro = Provider.of<CustomerCareWebMainProvider>(context,listen: false);
    return Column(
      children: [
        KeyboardListener(
          focusNode: FocusNode(),
          onKeyEvent: (event) {
            if (!_isDropdownOpen) return;

            if (event is KeyDownEvent) {
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                if (mounted) {
                  setState(() {
                    print(_selectedIndex);
                    print("_selectedIndexxxxxxxxxxxx");
                    _selectedIndex = (_selectedIndex + 1) % _filteredOptionsRoute.length;
                    _scrollToIndex(_selectedIndex);
                  });
                }
              } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                if (mounted) {
                  setState(() {
                    _selectedIndex = (_selectedIndex - 1 + _filteredOptionsRoute.length) %
                        _filteredOptionsRoute.length;
                    _scrollToIndex(_selectedIndex);
                  });
                }
              } else if (event.logicalKey == LogicalKeyboardKey.enter) {
                print("22222222222222222222");
                if (_filteredOptionsRoute.isNotEmpty) {
                  print("_filteredOptionsRoute1111111111111");
                  print(_filteredOptionsRoute[_selectedIndex].routeName);

                  _selectOptions(_filteredOptionsRoute[_selectedIndex]);
                }
              } else if (event.logicalKey == LogicalKeyboardKey.escape) {
                if (mounted) {
                  setState(() {
                    _isDropdownOpen = false;
                    _focusNode.unfocus();
                  });
                }
              }
            }
          },
          // focusNode: FocusNode(skipTraversal: true, canRequestFocus: false),
          // onKeyEvent: (event) {
          //   if (!_isDropdownOpen) return;
          //
          //   if (event is KeyDownEvent) {
          //     if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
          //       setState(() {
          //         _selectedIndex = (_selectedIndex + 1) % _filteredOptionsRoute.length;
          //         _scrollToIndex(_selectedIndex);
          //       });
          //     } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          //       setState(() {
          //         _selectedIndex = (_selectedIndex - 1 + _filteredOptionsRoute.length) %
          //             _filteredOptionsRoute.length;
          //         _scrollToIndex(_selectedIndex);
          //       });
          //     } else if (event.logicalKey == LogicalKeyboardKey.enter) {
          //       if (_filteredOptionsRoute.isNotEmpty) {
          //         _selectOptions(_filteredOptionsRoute[_selectedIndex]);
          //       }
          //     } else if (event.logicalKey == LogicalKeyboardKey.escape) {
          //       setState(() {
          //         _isDropdownOpen = false;
          //         _focusNode.unfocus();
          //       });
          //     }
          //   }
          // },
          child: Container(
            decoration: BoxDecoration(
              color: widget.backgroundColor?? Colors.white,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  decoration: InputDecoration(
                    hintText: widget.hint,
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[400],
                      fontFamily: 'Google Poppins',
                    ),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    suffixIcon: _controller.text.isNotEmpty
                        ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        if (mounted) {
                          setState(() {
                            _controller.clear();
                            custPro.locationController.clear();
                            print(widget.options.length.toString()+"asdasdasdasdad");
                            _filteredOptionsRoute = List.from(widget.options);

                            _isDropdownOpen = false;
                            _selectedIndex = 0;
                            _focusNode.unfocus();

                          });
                        }
                      },
                    )
                        : IconButton(
                      icon: Icon(
                        _isDropdownOpen
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        if (mounted) {
                          setState(() {
                            _isDropdownOpen = !_isDropdownOpen;
                            if (_isDropdownOpen) {
                              _focusNode.requestFocus();
                            } else {
                              _focusNode.unfocus();
                            }
                          });
                        }
                        if (_isDropdownOpen && widget.onTap != null) {
                          widget.onTap!();
                        }
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16.0, horizontal: 16.0),
                  ),
                  onTap: () {
                    if (mounted) {
                      setState(() {
                        _isDropdownOpen = true;
                        // FocusScope.of(context).unfocus();
                      });
                    }
                    if (widget.onTap != null) {
                      widget.onTap!();
                    }
                  },
                ),
                if (_isDropdownOpen)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    child: _filteredOptionsRoute.isEmpty
                        ? const ListTile(
                      title: Text(
                        'No locations found',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                        : ListView.builder(
                                              controller: _scrollController,
                                              itemCount: _filteredOptionsRoute.length,
                                              itemBuilder: (context, index) {
                        return Material(
                          color: Colors.transparent,
                          child: ListTile(
                            onTap: (){
                              print("dssdsdsdsdsdsd");
                              // Make sure the text field keeps focus so selection is not blocked
                              // FocusScope.of(context).requestFocus(_focusNode);

                              // Select the option
                              _selectOptions(_filteredOptionsRoute[index]);
                            },
                            title: Text(
                              _filteredOptionsRoute[index].routeNo,

                              style: TextStyle(
                                color: index == _selectedIndex
                                    ? Colors.black87
                                    : Colors.black87,
                                fontWeight: index == _selectedIndex
                                    ? FontWeight.normal
                                    : FontWeight.normal,
                              ),
                            ),
                            tileColor: index == _selectedIndex
                                ? Colors.blue.withOpacity(0.3)
                                : null,
                          ),
                        );
                                              },
                                            ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_filterOptions);
    _focusNode.removeListener(_handleFocusChange);
    _scrollController.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }
}

// class KeyboardAutocompleteTextFieldNewForRoute extends StatefulWidget {
//   final List<RouteModel> options;
//   final void Function(RouteModel)? onOptionSelected;
//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final String? hint;
//   final FocusNode? nextFocusNode;
//   final VoidCallback? onTap;
//   final bool enabled;
//
//   const KeyboardAutocompleteTextFieldNewForRoute({
//     Key? key,
//     required this.options,
//     this.onOptionSelected,
//     this.controller,
//     this.hint,
//     this.focusNode,
//     this.nextFocusNode,
//     this.onTap,
//     this.enabled = true,
//   }) : super(key: key);
//
//   @override
//   _KeyboardAutocompleteTextFieldNewForRouteState createState() =>
//       _KeyboardAutocompleteTextFieldNewForRouteState();
// }
//
// class _KeyboardAutocompleteTextFieldNewForRouteState
//     extends State<KeyboardAutocompleteTextFieldNewForRoute> {
//   late TextEditingController _controller;
//   late FocusNode _focusNode;
//
//   // Added persistent FocusNode for KeyboardListener
//   late FocusNode _keyboardListenerFocusNode;
//
//   bool _isDropdownOpen = false;
//   int _selectedIndex = 0;
//   final ScrollController _scrollController = ScrollController();
//   List<RouteModel> _filteredOptionsRoute = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = widget.controller ?? TextEditingController();
//     _focusNode = widget.focusNode ?? FocusNode();
//
//     _keyboardListenerFocusNode = FocusNode(); // Initialized here
//
//     _controller.addListener(_filterOptions);
//     _focusNode.addListener(_handleFocusChange);
//     _filteredOptionsRoute = List.from(widget.options);
//     print("initState called");
//     print("widget.options length: ${widget.options.length}");
//     print("_filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
//     if (widget.options.isEmpty) {
//       print("Warning: widget.options is empty!");
//     }
//   }
//
//   void _handleFocusChange() {
//     if (mounted) {
//       setState(() {
//         _isDropdownOpen = _focusNode.hasFocus;
//       });
//     }
//   }
//
//   void _filterOptions() {
//     if (mounted) {
//       setState(() {
//         if (_controller.text.isEmpty) {
//           _filteredOptionsRoute = List.from(widget.options);
//           print("Empty text, _filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
//         } else {
//           _filteredOptionsRoute = widget.options
//               .where((option) => option.routeNo
//               .toLowerCase()
//               .contains(_controller.text.toLowerCase()))
//               .toList();
//           print("Filtered text: ${_controller.text}, _filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
//         }
//         _selectedIndex = 0;
//       });
//     }
//   }
//
//   void _scrollToIndex(int index) {
//     final itemHeight = 56.0;
//     final targetOffset = index * itemHeight;
//     final viewportHeight = _scrollController.position.viewportDimension;
//
//     double scrollOffset =
//         targetOffset - (viewportHeight / 2) + (itemHeight / 2);
//
//     scrollOffset = scrollOffset.clamp(
//         _scrollController.position.minScrollExtent,
//         _scrollController.position.maxScrollExtent);
//
//     _scrollController.animateTo(
//       scrollOffset,
//       duration: const Duration(milliseconds: 200),
//       curve: Curves.easeInOut,
//     );
//   }
//
//   void _selectOptions(RouteModel vendor) {
//     print(vendor.routeName);
//     print("vendorvendorfffffffffffffffffffffffffffffffffff");
//     if (mounted) {
//       setState(() {
//         _controller.text = vendor.routeNo; // Use routeNo for display
//         _isDropdownOpen = false;
//         _focusNode.unfocus();
//
//         if (widget.onOptionSelected != null) {
//           widget.onOptionSelected!(vendor); // Pass the RouteModel object
//         }
//
//         if (widget.nextFocusNode != null) {
//           Future.delayed(const Duration(milliseconds: 500), () {
//             print("hjhjdsgsdfiyoaisodf");
//             widget.nextFocusNode!.requestFocus();
//           });
//         }
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     CustomerCareWebMainProvider custPro =
//     Provider.of<CustomerCareWebMainProvider>(context, listen: false);
//     return Column(
//       children: [
//         KeyboardListener(
//           focusNode: _keyboardListenerFocusNode, // Use persistent FocusNode here
//           onKeyEvent: (event) {
//             if (!_isDropdownOpen) return;
//
//             if (event is KeyDownEvent) {
//               if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
//                 setState(() {
//                   _selectedIndex = (_selectedIndex + 1) % _filteredOptionsRoute.length;
//                   _scrollToIndex(_selectedIndex);
//                 });
//               } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
//                 setState(() {
//                   _selectedIndex = (_selectedIndex - 1 + _filteredOptionsRoute.length) %
//                       _filteredOptionsRoute.length;
//                   _scrollToIndex(_selectedIndex);
//                 });
//               } else if (event.logicalKey == LogicalKeyboardKey.enter) {
//                 if (_filteredOptionsRoute.isNotEmpty) {
//                   _selectOptions(_filteredOptionsRoute[_selectedIndex]);
//                 }
//               } else if (event.logicalKey == LogicalKeyboardKey.escape) {
//                 setState(() {
//                   _isDropdownOpen = false;
//                   _focusNode.unfocus();
//                 });
//               }
//             }
//           },
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12.0),
//             ),
//             child: Column(
//               children: [
//                 TextField(
//                   controller: _controller,
//                   focusNode: _focusNode,
//                   enabled: widget.enabled,
//                   decoration: InputDecoration(
//                     hintText: widget.hint,
//                     hintStyle: TextStyle(
//                       fontSize: 13,
//                       color: Colors.grey[400],
//                       fontFamily: 'Google Poppins',
//                     ),
//                     prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                     suffixIcon: _controller.text.isNotEmpty
//                         ? IconButton(
//                       icon: const Icon(Icons.clear),
//                       onPressed: () {
//                         if (mounted) {
//                           setState(() {
//                             _controller.clear();
//                             custPro.locationController.clear();
//                             print(
//                                 widget.options.length.toString() +
//                                     "asdasdasdasdad");
//                             _filteredOptionsRoute = List.from(widget.options);
//
//                             _isDropdownOpen = false;
//                             _selectedIndex = 0;
//                             _focusNode.unfocus();
//                           });
//                         }
//                       },
//                     )
//                         : IconButton(
//                       icon: Icon(
//                         _isDropdownOpen
//                             ? Icons.arrow_drop_up
//                             : Icons.arrow_drop_down,
//                         color: Colors.grey,
//                       ),
//                       onPressed: () {
//                         if (mounted) {
//                           setState(() {
//                             _isDropdownOpen = !_isDropdownOpen;
//                             if (_isDropdownOpen) {
//                               _focusNode.requestFocus();
//                             } else {
//                               _focusNode.unfocus();
//                             }
//                           });
//                         }
//                         if (_isDropdownOpen && widget.onTap != null) {
//                           widget.onTap!();
//                         }
//                       },
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12.0),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(
//                         vertical: 16.0, horizontal: 16.0),
//                   ),
//                   onTap: () {
//                     if (mounted) {
//                       setState(() {
//                         _isDropdownOpen = true;
//                         // _focusNode.unfocus();
//                       });
//                     }
//                     if (widget.onTap != null) {
//                       widget.onTap!();
//                     }
//                   },
//                 ),
//                 if (_isDropdownOpen)
//                   Container(
//                     constraints: const BoxConstraints(maxHeight: 200),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       border: Border(
//                         top: BorderSide(color: Colors.grey.shade200),
//                       ),
//                     ),
//                     child: _filteredOptionsRoute.isEmpty
//                         ? const ListTile(
//                       title: Text(
//                         'No locations found',
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                     )
//                         : ListView.builder(
//                       controller: _scrollController,
//                       itemCount: _filteredOptionsRoute.length,
//
//                       itemBuilder: (context, index) {
//
//                         return Material(
//                           color: Colors.transparent,
//                           child: InkWell(
//                             onTap: (){
//                               print("Tile tapped: ${_filteredOptionsRoute[index].routeName} 123");
//                             },
//                             child: ListTile(
//                               hoverColor: Colors.green,
//                               onTap: () {
//                                 print(
//                                     "Tile tapped: ${_filteredOptionsRoute[index].routeName}");
//                                 // Make sure the text field keeps focus so selection is not blocked
//                                 FocusScope.of(context).requestFocus(_focusNode);
//
//                                 // Select the option
//                                 _selectOptions(_filteredOptionsRoute[index]);
//                               },
//
//                               title: Text(
//                                 _filteredOptionsRoute[index].routeNo,
//                                 style: TextStyle(
//                                   color: index == _selectedIndex
//                                       ? Colors.black87
//                                       : Colors.black87,
//                                   fontWeight: index == _selectedIndex
//                                       ? FontWeight.normal
//                                       : FontWeight.normal,
//                                 ),
//                               ),
//                               tileColor: index == _selectedIndex
//                                   ? Colors.blue.withOpacity(0.3)
//                                   : null,
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   void dispose() {
//     _controller.removeListener(_filterOptions);
//     _focusNode.removeListener(_handleFocusChange);
//     _scrollController.dispose();
//
//     _keyboardListenerFocusNode.dispose(); // Dispose the keyboard listener focus node
//
//     if (widget.controller == null) {
//       _controller.dispose();
//     }
//     if (widget.focusNode == null) {
//       _focusNode.dispose();
//     }
//     super.dispose();
//   }
// }
///

// class KeyboardAutocompleteTextFieldNewForRoute extends StatefulWidget {
//   final List<RouteModel> options;
//   final void Function(RouteModel)? onOptionSelected;
//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final String? hint;
//   final FocusNode? nextFocusNode;
//   final VoidCallback? onTap;
//   final bool enabled;
//
//   const KeyboardAutocompleteTextFieldNewForRoute({
//     Key? key,
//     required this.options,
//     this.onOptionSelected,
//     this.controller,
//     this.hint,
//     this.focusNode,
//     this.nextFocusNode,
//     this.onTap,
//     this.enabled = true,
//   }) : super(key: key);
//
//   @override
//   _KeyboardAutocompleteTextFieldNewForRouteState createState() =>
//       _KeyboardAutocompleteTextFieldNewForRouteState();
// }
//
// class _KeyboardAutocompleteTextFieldNewForRouteState
//     extends State<KeyboardAutocompleteTextFieldNewForRoute> {
//   late TextEditingController _controller;
//   late FocusNode _focusNode;
//   late FocusNode _keyboardFocusNode;
//   bool _isDropdownOpen = false;
//   int _selectedIndex = 0;
//   final ScrollController _scrollController = ScrollController();
//   List<RouteModel> _filteredOptionsRoute = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = widget.controller ?? TextEditingController();
//     _focusNode = widget.focusNode ?? FocusNode();
//     _keyboardFocusNode = FocusNode();
//
//     _controller.addListener(_filterOptions);
//     _focusNode.addListener(_handleFocusChange);
//     _filteredOptionsRoute = List.from(widget.options);
//     print("initState called");
//     print("widget.options length: ${widget.options.length}");
//     print("_filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
//     if (widget.options.isEmpty) {
//       print("Warning: widget.options is empty!");
//     }
//   }
//
//   void _handleFocusChange() {
//     if (mounted) {
//       setState(() {
//         _isDropdownOpen = _focusNode.hasFocus;
//       });
//
//       // Request keyboard focus when text field gains focus
//       if (_focusNode.hasFocus) {
//         Future.microtask(() {
//           if (mounted && _focusNode.hasFocus) {
//             _keyboardFocusNode.requestFocus();
//           }
//         });
//       }
//     }
//   }
//
//   void _filterOptions() {
//     if (mounted) {
//       setState(() {
//         if (_controller.text.isEmpty) {
//           _filteredOptionsRoute = List.from(widget.options);
//           print("Empty text, _filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
//         } else {
//           _filteredOptionsRoute = widget.options
//               .where((option) => option.routeNo
//               .toLowerCase()
//               .contains(_controller.text.toLowerCase()))
//               .toList();
//           print("Filtered text: ${_controller.text}, _filteredOptionsRoute length: ${_filteredOptionsRoute.length}");
//         }
//         _selectedIndex = 0;
//       });
//     }
//   }
//
//   void _scrollToIndex(int index) {
//     final itemHeight = 56.0;
//     final targetOffset = index * itemHeight;
//     final viewportHeight = _scrollController.position.viewportDimension;
//
//     double scrollOffset =
//         targetOffset - (viewportHeight / 2) + (itemHeight / 2);
//
//     scrollOffset = scrollOffset.clamp(
//         _scrollController.position.minScrollExtent,
//         _scrollController.position.maxScrollExtent);
//
//     _scrollController.animateTo(
//       scrollOffset,
//       duration: const Duration(milliseconds: 200),
//       curve: Curves.easeInOut,
//     );
//   }
//
//   void _selectOptions(RouteModel vendor) {
//     print(vendor.routeName);
//     print("vendorvendorfffffffffffffffffffffffffffffffffff");
//     if (mounted) {
//       setState(() {
//         _controller.text = vendor.routeNo; // Use routeNo for display
//         _isDropdownOpen = false;
//         _focusNode.unfocus();
//
//         if (widget.onOptionSelected != null) {
//           widget.onOptionSelected!(vendor); // Pass the RouteModel object
//         }
//
//         if (widget.nextFocusNode != null) {
//           widget.nextFocusNode!.requestFocus();
//         }
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         KeyboardListener(
//           focusNode: _keyboardFocusNode,
//           onKeyEvent: (event) {
//             if (!_isDropdownOpen || _filteredOptionsRoute.isEmpty) return;
//
//             if (event is KeyDownEvent) {
//               if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
//                 setState(() {
//                   _selectedIndex = (_selectedIndex + 1) % _filteredOptionsRoute.length;
//                   _scrollToIndex(_selectedIndex);
//                 });
//               } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
//                 setState(() {
//                   _selectedIndex = (_selectedIndex - 1 + _filteredOptionsRoute.length) %
//                       _filteredOptionsRoute.length;
//                   _scrollToIndex(_selectedIndex);
//                 });
//               } else if (event.logicalKey == LogicalKeyboardKey.enter) {
//                 if (_filteredOptionsRoute.isNotEmpty) {
//                   _selectOptions(_filteredOptionsRoute[_selectedIndex]);
//                 }
//               } else if (event.logicalKey == LogicalKeyboardKey.escape) {
//                 setState(() {
//                   _isDropdownOpen = false;
//                   _focusNode.unfocus();
//                 });
//               }
//             }
//           },
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12.0),
//             ),
//             child: Column(
//               children: [
//                 TextField(
//                   controller: _controller,
//                   focusNode: _focusNode,
//                   enabled: widget.enabled,
//                   decoration: InputDecoration(
//                     hintText: widget.hint,
//                     hintStyle: TextStyle(
//                       fontSize: 13,
//                       color: Colors.grey[400],
//                       fontFamily: 'Google Poppins',
//                     ),
//                     prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                     suffixIcon: _controller.text.isNotEmpty
//                         ? IconButton(
//                       icon: const Icon(Icons.clear),
//                       onPressed: () {
//                         if (mounted) {
//                           setState(() {
//                             _controller.clear();
//                             print(widget.options.length.toString()+"asdasdasdasdad");
//                             _filteredOptionsRoute = List.from(widget.options);
//                             _isDropdownOpen = false;
//                             _selectedIndex = 0;
//                             _focusNode.unfocus();
//                           });
//                         }
//                       },
//                     )
//                         : IconButton(
//                       icon: Icon(
//                         _isDropdownOpen
//                             ? Icons.arrow_drop_up
//                             : Icons.arrow_drop_down,
//                         color: Colors.grey,
//                       ),
//                       onPressed: () {
//                         if (mounted) {
//                           setState(() {
//                             _isDropdownOpen = !_isDropdownOpen;
//                             if (_isDropdownOpen) {
//                               _focusNode.requestFocus();
//                               // Request keyboard focus after text field focus
//                               Future.microtask(() {
//                                 if (mounted && _focusNode.hasFocus) {
//                                   _keyboardFocusNode.requestFocus();
//                                 }
//                               });
//                             } else {
//                               _focusNode.unfocus();
//                             }
//                           });
//                         }
//                         if (_isDropdownOpen && widget.onTap != null) {
//                           widget.onTap!();
//                         }
//                       },
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12.0),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(
//                         vertical: 16.0, horizontal: 16.0),
//                   ),
//                   onTap: () {
//                     if (mounted) {
//                       setState(() {
//                         _isDropdownOpen = true;
//                       });
//                       // Request focus for keyboard listener after text field has focus
//                       Future.microtask(() {
//                         if (mounted && _focusNode.hasFocus) {
//                           _keyboardFocusNode.requestFocus();
//                         }
//                       });
//                     }
//                     if (widget.onTap != null) {
//                       widget.onTap!();
//                     }
//                   },
//                 ),
//                 if (_isDropdownOpen)
//                   Container(
//                     constraints: const BoxConstraints(maxHeight: 200),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       border: Border(
//                         top: BorderSide(color: Colors.grey.shade200),
//                       ),
//                     ),
//                     child: _filteredOptionsRoute.isEmpty
//                         ? const ListTile(
//                       title: Text(
//                         'No locations found',
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                     )
//                         : ListView.builder(
//                       controller: _scrollController,
//                       itemCount: _filteredOptionsRoute.length,
//                       itemBuilder: (context, index) {
//                         return Material(
//                           color: Colors.transparent,
//                           child: InkWell(
//                             onTap: () {
//                               print("dssdsdsdsdsdsd - ListTile tapped: ${_filteredOptionsRoute[index].routeNo}");
//                               // Select the option immediately
//                               _selectOptions(_filteredOptionsRoute[index]);
//                             },
//                             child: Container(
//                               color: index == _selectedIndex
//                                   ? Colors.blue.withOpacity(0.3)
//                                   : null,
//                               child: ListTile(
//                                 title: Text(
//                                   _filteredOptionsRoute[index].routeNo,
//                                   style: TextStyle(
//                                     color: index == _selectedIndex
//                                         ? Colors.black87
//                                         : Colors.black87,
//                                     fontWeight: index == _selectedIndex
//                                         ? FontWeight.normal
//                                         : FontWeight.normal,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   void dispose() {
//     _controller.removeListener(_filterOptions);
//     _focusNode.removeListener(_handleFocusChange);
//     _scrollController.dispose();
//     _keyboardFocusNode.dispose();
//     if (widget.controller == null) {
//       _controller.dispose();
//     }
//     if (widget.focusNode == null) {
//       _focusNode.dispose();
//     }
//     super.dispose();
//   }
// }
///

class KeyboardAutocompleteTextFieldNewForBuildingLocation extends StatefulWidget {
  final List<BuildingModel> options;
  final void Function(BuildingModel)? onOptionSelected; // Changed to BuildingModel
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final FocusNode? nextFocusNode;
  final VoidCallback? onTap;
  final bool enabled;
  final Color? backgroundColor;

  const KeyboardAutocompleteTextFieldNewForBuildingLocation({
    Key? key,
    required this.options,
    this.onOptionSelected,
    this.controller,
    this.hint,
    this.focusNode,
    this.nextFocusNode,
    this.onTap,
    this.enabled = true,
    this.backgroundColor,
  }) : super(key: key);

  @override
  _KeyboardAutocompleteTextFieldNewForBuildingLocationState createState() =>
      _KeyboardAutocompleteTextFieldNewForBuildingLocationState();
}

class _KeyboardAutocompleteTextFieldNewForBuildingLocationState
    extends State<KeyboardAutocompleteTextFieldNewForBuildingLocation> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isDropdownOpen = false;
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();
  List<BuildingModel> _filteredOptions = [];

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _controller.addListener(_filterOptions);
    _focusNode.addListener(_handleFocusChange);
    _filteredOptions = List.from(widget.options);

    // Log for debugging
    if (widget.options.isEmpty) {
      print("Warning: widget.options is empty!");
    } else {
      print("initState: _filteredOptions length: ${_filteredOptions.length}");
    }
  }

  @override
  void didUpdateWidget(covariant KeyboardAutocompleteTextFieldNewForBuildingLocation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options != widget.options || oldWidget.controller != widget.controller) {
      if (oldWidget.controller != widget.controller) {
        oldWidget.controller?.removeListener(_filterOptions);
        _controller = widget.controller ?? TextEditingController();
        _controller.addListener(_filterOptions);
      }
      _filterOptions(updateState: false);
    }
  }

  void _handleFocusChange() {
    if (mounted) {
      if (_focusNode.hasFocus) {
        setState(() {
          _isDropdownOpen = true;
          _filterOptions();
        });
      } else {
        Future.delayed(const Duration(milliseconds: 250), () {
          if (mounted && !_focusNode.hasFocus) {
            setState(() {
              _isDropdownOpen = false;
            });
          }
        });
      }
    }
  }

  void _filterOptions({bool updateState = true}) {
    if (!mounted) return;

    void updateLogic() {
      if (_controller.text.isEmpty) {
        _filteredOptions = List.from(widget.options);
        _isDropdownOpen = false;
        _selectedIndex = 0;

        // ✅ CLEAR PROVIDER DATA HERE
        // provider.buildingDataClear();
      } else {
        _filteredOptions = widget.options
            .where((option) =>
            option.buildingName
                .toLowerCase()
                .contains(_controller.text.toLowerCase()))
            .toList();
      }
    }

    if (updateState) {
      setState(updateLogic);
    } else {
      updateLogic();
    }
  }


  void _scrollToIndex(int index) {
    if (_filteredOptions.isEmpty) return;

    const double itemHeight = 56.0; // Match ListTile height
    final targetOffset = index * itemHeight;
    final viewportHeight = _scrollController.position.viewportDimension;

    double scrollOffset =
        targetOffset - (viewportHeight / 2) + (itemHeight / 2);

    scrollOffset = scrollOffset.clamp(
        _scrollController.position.minScrollExtent,
        _scrollController.position.maxScrollExtent);

    _scrollController.animateTo(
      scrollOffset,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  void _selectOptions(BuildingModel building) {
    if (mounted) {
      setState(() {
        _controller.text = building.buildingName; // Adjust to the appropriate property
        _isDropdownOpen = false;
        _focusNode.unfocus();

        if (widget.onOptionSelected != null) {
          widget.onOptionSelected!(building); // Pass the BuildingModel object
          print("Selected option: ${building.buildingName}");
        }

        if (widget.nextFocusNode != null) {
          widget.nextFocusNode!.requestFocus();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Focus(
          skipTraversal: true,
          canRequestFocus: false,
          onKey: (FocusNode node, RawKeyEvent event) {
            if (!_isDropdownOpen || _filteredOptions.isEmpty) {
              return KeyEventResult.ignored;
            }

            if (event is RawKeyDownEvent) {
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                if (mounted) {
                  setState(() {
                    _selectedIndex =
                        (_selectedIndex + 1) % _filteredOptions.length;
                    _scrollToIndex(_selectedIndex);
                    print("Arrow down: _selectedIndex = $_selectedIndex");
                  });
                }
                return KeyEventResult.handled;
              } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                if (mounted) {
                  setState(() {
                    _selectedIndex = (_selectedIndex - 1 + _filteredOptions.length) %
                        _filteredOptions.length;
                    _scrollToIndex(_selectedIndex);
                    print("Arrow up: _selectedIndex = $_selectedIndex");
                  });
                }
                return KeyEventResult.handled;
              } else if (event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.numpadEnter) {
                if (_filteredOptions.isNotEmpty && _selectedIndex >= 0 && _selectedIndex < _filteredOptions.length) {
                  print("Enter pressed: Selecting ${_filteredOptions[_selectedIndex].buildingName}");
                  _selectOptions(_filteredOptions[_selectedIndex]);
                }
                return KeyEventResult.handled;
              } else if (event.logicalKey == LogicalKeyboardKey.escape) {
                if (mounted) {
                  setState(() {
                    _isDropdownOpen = false;
                    _focusNode.unfocus();
                    print("Escape pressed: Dropdown closed");
                  });
                }
                return KeyEventResult.handled;
              }
            }
            return KeyEventResult.ignored;
          },
          child: Container(
            decoration: BoxDecoration(
              color: widget.backgroundColor??Colors.white, // Use myColors.whiteFFFF if defined
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Column(
              children: [
                Consumer
                  <CustomerCareWebMainProvider>(
                  builder: (ctx,v,child) {
                    return TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      enabled: widget.enabled,
                      decoration: InputDecoration(
                        hintText: widget.hint,
                        hintStyle: TextStyle(
                          fontSize: 13, // Use fontSize.font13 if defined
                          color: Colors.grey[400], // Use myColors.grey5454 if defined
                          fontFamily: 'Google Poppins',
                        ),
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        suffixIcon: _controller.text.isNotEmpty
                            ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            if (mounted) {
                              setState(() {
                                _controller.clear();
                                _filteredOptions = List.from(widget.options);
                                _isDropdownOpen = false;
                                _selectedIndex = 0;
                                _focusNode.unfocus();
                                print("Clear pressed: Options reset, dropdown closed");
                              });
                            }
                          },
                        )
                            : IconButton(
                          icon: Icon(
                            _isDropdownOpen
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            if (mounted) {
                              setState(() {
                                _isDropdownOpen = !_isDropdownOpen;
                                if (_isDropdownOpen) {
                                  _focusNode.requestFocus();
                                } else {
                                  _focusNode.unfocus();
                                }
                                print("Dropdown toggled: _isDropdownOpen = $_isDropdownOpen");
                              });
                            }
                            if (_isDropdownOpen && widget.onTap != null) {
                              widget.onTap!();
                            }
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:  EdgeInsets.symmetric(
                            vertical: 16.0, horizontal: 16.0),
                      ),
                      onTap: () {
                        if (mounted) {
                          setState(() {
                            _isDropdownOpen = true;
                            print("TextField tapped: Dropdown opened");
                          });
                        }
                        if (widget.onTap != null) {
                          widget.onTap!();
                        }
                      },
                    );
                  }
                ),
                if (_isDropdownOpen)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      color: Colors.white, // Use myColors.whiteFFFF if defined
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    child: _filteredOptions.isEmpty
                        ? const ListTile(
                      title: Text(
                        'No buildings found',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                        : ListView.builder(
                            controller: _scrollController,
                            itemCount: _filteredOptions.length,
                            itemBuilder: (context, index) {
                              final option = _filteredOptions[index];
                              final provider =
                                  context.read<CustomerCareWebMainProvider>();
                              final sec = option.section;
                              final route = option.buildingRoute.isNotEmpty
                                  ? option.buildingRoute
                                  : (provider.routeController.text.trim().isNotEmpty
                                      ? provider.routeController.text.trim()
                                      : provider.routeNo);
                              final staffName =
                                  provider.getStaffForRouteAndSection(route, sec);
                              final subtitleText = [
                                if (sec.isNotEmpty) '$sec',
                                if (staffName.isNotEmpty)
                                  'Staff: $staffName',
                              ].join(' | ');

                              return Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () => _selectOptions(option),
                                  child: ListTile(
                                    title: Text(
                                      option.buildingName,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontWeight: index == _selectedIndex
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                    ),
                                    subtitle: subtitleText.isNotEmpty
                                        ? Text(
                                            subtitleText,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          )
                                        : null,
                                    tileColor: index == _selectedIndex
                                        ? Colors.blue.withOpacity(0.15)
                                        : null,
                                  ),
                                ),
                              );
                            },
                          ),
              )]
            
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_filterOptions);
    _focusNode.removeListener(_handleFocusChange);
    _scrollController.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    print("Widget disposed");
    super.dispose();
  }
}

class KeyboardAutocompleteTextFieldNewForBuildingNumber extends StatefulWidget {
  final List<BuildingModel> options;
  final void Function(BuildingModel)? onOptionSelected; // Changed to BuildingModel
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final FocusNode? nextFocusNode;
  final VoidCallback? onTap;
  final bool enabled;
  final Color? backgroundColor;

  const KeyboardAutocompleteTextFieldNewForBuildingNumber ({
    Key? key,
    required this.options,
    this.onOptionSelected,
    this.controller,
    this.hint,
    this.focusNode,
    this.nextFocusNode,
    this.onTap,
    this.enabled = true,
    this.backgroundColor,
  }) : super(key: key);

  @override
  _KeyboardAutocompleteTextFieldNewForBuildingNumberState createState() =>
      _KeyboardAutocompleteTextFieldNewForBuildingNumberState();
}

class _KeyboardAutocompleteTextFieldNewForBuildingNumberState
    extends State<KeyboardAutocompleteTextFieldNewForBuildingNumber> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isDropdownOpen = false;
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();
  List<BuildingModel> _filteredOptions = [];

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _controller.addListener(_filterOptions);
    _focusNode.addListener(_handleFocusChange);
    _filteredOptions = List.from(widget.options);

    // Log for debugging
    if (widget.options.isEmpty) {
      print("Warning: widget.options is empty!");
    } else {
      print("initState: _filteredOptions length: ${_filteredOptions.length}");
    }
  }

  @override
  void didUpdateWidget(covariant KeyboardAutocompleteTextFieldNewForBuildingNumber oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options != widget.options || oldWidget.controller != widget.controller) {
      if (oldWidget.controller != widget.controller) {
        oldWidget.controller?.removeListener(_filterOptions);
        _controller = widget.controller ?? TextEditingController();
        _controller.addListener(_filterOptions);
      }
      _filterOptions(updateState: false);
    }
  }

  void _handleFocusChange() {
    if (mounted) {
      if (_focusNode.hasFocus) {
        setState(() {
          _isDropdownOpen = true;
          _filterOptions();
        });
      } else {
        Future.delayed(const Duration(milliseconds: 250), () {
          if (mounted && !_focusNode.hasFocus) {
            setState(() {
              _isDropdownOpen = false;
            });
          }
        });
      }
    }
  }

  void _filterOptions({bool updateState = true}) {
    if (!mounted) return;

    void updateLogic() {
      if (_controller.text.isEmpty) {
        _filteredOptions = List.from(widget.options);
        print("Empty text, _filteredOptions length: ${_filteredOptions.length}");
      } else {
        _filteredOptions = widget.options
            .where((option) => option.buildingNumber // Adjust to the appropriate property
            .toLowerCase()
            .contains(_controller.text.toLowerCase()))
            .toList();
        print(
            "Filtered text: ${_controller.text}, _filteredOptions length: ${_filteredOptions.length}");
      }
      _selectedIndex = 0;
      // Keep dropdown open if user is typing, even if no matches found
      // This allows manual typing when no buildings are listed
      if (_controller.text.isNotEmpty && _filteredOptions.isEmpty) {
        _isDropdownOpen = false; // Close dropdown when no matches, but allow typing
      }
    }

    if (updateState) {
      setState(updateLogic);
    } else {
      updateLogic();
    }
  }

  void _scrollToIndex(int index) {
    if (_filteredOptions.isEmpty) return;

    const double itemHeight = 56.0; // Match ListTile height
    final targetOffset = index * itemHeight;
    final viewportHeight = _scrollController.position.viewportDimension;

    double scrollOffset =
        targetOffset - (viewportHeight / 2) + (itemHeight / 2);

    scrollOffset = scrollOffset.clamp(
        _scrollController.position.minScrollExtent,
        _scrollController.position.maxScrollExtent);

    _scrollController.animateTo(
      scrollOffset,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  void _selectOptions(BuildingModel building) {
    if (mounted) {
      setState(() {
        _controller.text = building.buildingNumber; // Adjust to the appropriate property
        _isDropdownOpen = false;
        _focusNode.unfocus();

        if (widget.onOptionSelected != null) {
          widget.onOptionSelected!(building); // Pass the BuildingModel object
          print("Selected option: ${building.buildingNumber}");
        }

        if (widget.nextFocusNode != null) {
          widget.nextFocusNode!.requestFocus();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Focus(
          skipTraversal: true,
          canRequestFocus: false,
          onKey: (FocusNode node, RawKeyEvent event) {
            if (!_isDropdownOpen || _filteredOptions.isEmpty) {
              return KeyEventResult.ignored;
            }

            if (event is RawKeyDownEvent) {
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                if (mounted) {
                  setState(() {
                    _selectedIndex =
                        (_selectedIndex + 1) % _filteredOptions.length;
                    _scrollToIndex(_selectedIndex);
                    print("Arrow down: _selectedIndex = $_selectedIndex");
                  });
                }
                return KeyEventResult.handled;
              } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                if (mounted) {
                  setState(() {
                    _selectedIndex = (_selectedIndex - 1 + _filteredOptions.length) %
                        _filteredOptions.length;
                    _scrollToIndex(_selectedIndex);
                    print("Arrow up: _selectedIndex = $_selectedIndex");
                  });
                }
                return KeyEventResult.handled;
              } else if (event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.numpadEnter) {
                if (_filteredOptions.isNotEmpty && _selectedIndex >= 0 && _selectedIndex < _filteredOptions.length) {
                  print("Enter pressed: Selecting ${_filteredOptions[_selectedIndex].buildingName}");
                  _selectOptions(_filteredOptions[_selectedIndex]);
                }
                return KeyEventResult.handled;
              } else if (event.logicalKey == LogicalKeyboardKey.escape) {
                if (mounted) {
                  setState(() {
                    _isDropdownOpen = false;
                    _focusNode.unfocus();
                    print("Escape pressed: Dropdown closed");
                  });
                }
                return KeyEventResult.handled;
              }
            }
            return KeyEventResult.ignored;
          },
          child: Container(
            decoration: BoxDecoration(
              color: widget.backgroundColor??Colors.white, // Use myColors.whiteFFFF if defined
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  decoration: InputDecoration(
                    hintText: widget.hint,
                    hintStyle: TextStyle(
                      fontSize: 13, // Use fontSize.font13 if defined
                      color: Colors.grey[400], // Use myColors.grey5454 if defined
                      fontFamily: 'Google Poppins',
                    ),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    suffixIcon: _controller.text.isNotEmpty
                        ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        if (mounted) {
                          setState(() {
                            _controller.clear();
                            _filteredOptions = List.from(widget.options);
                            _isDropdownOpen = false;
                            _selectedIndex = 0;
                            _focusNode.unfocus();
                            print("Clear pressed: Options reset, dropdown closed");
                          });
                        }
                      },
                    )
                        : IconButton(
                      icon: Icon(
                        _isDropdownOpen
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        if (mounted) {
                          setState(() {
                            _isDropdownOpen = !_isDropdownOpen;
                            if (_isDropdownOpen) {
                              _focusNode.requestFocus();
                            } else {
                              _focusNode.unfocus();
                            }
                            print("Dropdown toggled: _isDropdownOpen = $_isDropdownOpen");
                          });
                        }
                        if (_isDropdownOpen && widget.onTap != null) {
                          widget.onTap!();
                        }
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:  EdgeInsets.symmetric(
                        vertical: 16.0, horizontal: 16.0),
                  ),
                  onTap: () {
                    if (mounted) {
                      setState(() {
                        _isDropdownOpen = true;
                        print("TextField tapped: Dropdown opened");
                      });
                    }
                    if (widget.onTap != null) {
                      widget.onTap!();
                    }
                  },
                ),
                if (_isDropdownOpen)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      color: Colors.white, // Use myColors.whiteFFFF if defined
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    child: _filteredOptions.isEmpty
                        ? const ListTile(
                      title: Text(
                        'No buildings found',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                        : ListView.builder(
                            controller: _scrollController,
                            itemCount: _filteredOptions.length,
                            itemBuilder: (context, index) {
                              final option = _filteredOptions[index];
                              final provider =
                                  context.read<CustomerCareWebMainProvider>();
                              final sec = option.section;
                              final route = option.buildingRoute.isNotEmpty
                                  ? option.buildingRoute
                                  : (provider.routeController.text.trim().isNotEmpty
                                      ? provider.routeController.text.trim()
                                      : provider.routeNo);
                              final staffName =
                                  provider.getStaffForRouteAndSection(route, sec);
                              final subtitleText = [
                                // if (option.buildingName.isNotEmpty)
                                //   option.buildingName,
                                if (sec.isNotEmpty) '$sec',
                                if (staffName.isNotEmpty)
                                  'Staff: $staffName',
                              ].join(' | ');

                              return Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () => _selectOptions(option),
                                  child: ListTile(
                                    title: Text(
                                      option.buildingNumber.isNotEmpty
                                          ? option.buildingNumber
                                          : option.buildingName,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontWeight: index == _selectedIndex
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                    ),
                                    subtitle: subtitleText.isNotEmpty
                                        ? Text(
                                            subtitleText,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          )
                                        : null,
                                    tileColor: index == _selectedIndex
                                        ? Colors.blue.withOpacity(0.15)
                                        : null,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_filterOptions);
    _focusNode.removeListener(_handleFocusChange);
    _scrollController.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    print("Widget disposed");
    super.dispose();
  }
}



class KeyboardAutocompleteTextFieldSuppliers extends StatefulWidget {
  final List<String> options;
  final void Function(String)? onOptionSelected;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final FocusNode? nextFocusNode;
  final VoidCallback? onTap;
  final bool enabled;

  const KeyboardAutocompleteTextFieldSuppliers({
    Key? key,
    required this.options,
    this.onOptionSelected,
    this.controller,
    this.hint,
    this.focusNode,
    this.nextFocusNode,
    this.onTap,
    this.enabled = true,
  }) : super(key: key);

  @override
  State<KeyboardAutocompleteTextFieldSuppliers> createState() =>
      _KeyboardAutocompleteTextFieldSuppliersState();
}

class _KeyboardAutocompleteTextFieldSuppliersState
    extends State<KeyboardAutocompleteTextFieldSuppliers> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isDropdownOpen = false;
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();
  List<String> _filteredOptions = [];

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();

    _controller.addListener(_filterOptions);
    _focusNode.addListener(_handleFocusChange);

    // Initially show full list
    _filteredOptions = List.from(widget.options);
  }

  void _handleFocusChange() {
    if (!mounted) return;
    if (_focusNode.hasFocus) {
      setState(() {
        _isDropdownOpen = true;
        _filterOptions();
      });
    } else {
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted && !_focusNode.hasFocus) {
          setState(() {
            _isDropdownOpen = false;
          });
        }
      });
    }
  }

  void _filterOptions() {
    if (!mounted) return;
    setState(() {
      if (_controller.text.isEmpty) {
        _filteredOptions = List.from(widget.options);
      } else {
        _filteredOptions = widget.options
            .where((option) =>
            option.toLowerCase().contains(_controller.text.toLowerCase()))
            .toList();
      }
      _selectedIndex = 0;
    });
  }

  void _selectOption(String value) {
    if (!mounted) return;
    setState(() {
      _controller.text = value;
      _isDropdownOpen = false;
      _focusNode.unfocus();

      widget.onOptionSelected?.call(value);

      if (widget.nextFocusNode != null) {
        widget.nextFocusNode!.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          enabled: widget.enabled,
          decoration: InputDecoration(
            hintText: widget.hint ?? "Search supplier",
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            suffixIcon: Icon(
              _isDropdownOpen ? Icons.arrow_drop_up : Icons.arrow_drop_down,
              color: Colors.grey,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
            const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          ),
          onTap: () {
            setState(() {
              _isDropdownOpen = true;
              _filterOptions();
            });
            widget.onTap?.call();
          },
        ),
        if (_isDropdownOpen)
          Container(
            constraints: const BoxConstraints(maxHeight: 200),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey.shade200),
              ),
            ),
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _filteredOptions.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () => _selectOption(_filteredOptions[index]),
                  child: ListTile(
                    title: Text(_filteredOptions[index]),
                    tileColor: index == _selectedIndex
                        ? Colors.blue.withOpacity(0.1)
                        : null,
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_filterOptions);
    _focusNode.removeListener(_handleFocusChange);

    _scrollController.dispose();
    if (widget.controller == null) _controller.dispose();
    if (widget.focusNode == null) _focusNode.dispose();

    super.dispose();
  }
}


