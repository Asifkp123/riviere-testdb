import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class CustomSearchFieldForReports extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final double? width;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final bool readOnly;

  const CustomSearchFieldForReports({
    super.key,
    this.controller,
    this.hintText = 'Search name, id, number',
    this.width,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 36,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        onTap: onTap,
        readOnly: readOnly,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade500,
          ),
          prefixIcon: Icon(
            Icons.search,
            size: 18,
            color: Colors.grey.shade500,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 36,
            minHeight: 36,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Colors.grey.shade400,
            ),
          ),
        ),
      ),
    );
  }
}

class DateFilterWidget extends StatelessWidget {
  final String heading;
  final String hintText;
  final DateTimeRange? selectedDateRange;
  final ValueChanged<DateTimeRange?>? onChanged;
  final double width;

  const DateFilterWidget({
    super.key,
    this.heading = 'Date',
    this.hintText = 'Select Date Range',
    this.selectedDateRange,
    this.onChanged,
    this.width = 170,
  });

  Future<void> _selectDateRange(BuildContext context) async {
    DateTime? tempStart = selectedDateRange?.start;
    DateTime? tempEnd = selectedDateRange?.end;
    bool isManual = false;

    final fromController = TextEditingController(
      text: tempStart != null
          ? "${tempStart.day.toString().padLeft(2, '0')}/${tempStart.month.toString().padLeft(2, '0')}/${tempStart.year}"
          : "",
    );
    final toController = TextEditingController(
      text: tempEnd != null
          ? "${tempEnd.day.toString().padLeft(2, '0')}/${tempEnd.month.toString().padLeft(2, '0')}/${tempEnd.year}"
          : "",
    );

    await showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
            
              surfaceTintColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 360,
                height: 430,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          heading.isNotEmpty ? heading : "Select Date Range",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                isManual
                                    ? Icons.calendar_month
                                    : Icons.edit_calendar_outlined,
                                size: 20,
                                color: const Color(0xFF304BA5),
                              ),
                              tooltip: isManual
                                  ? "Switch to Calendar"
                                  : "Switch to Manual Input",
                              onPressed: () {
                                setDialogState(() {
                                  isManual = !isManual;
                                });
                              },
                            ),
                            InkWell(
                              onTap: () => Navigator.pop(ctx),
                              borderRadius: BorderRadius.circular(15),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFF1F3F5),
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 16,
                                  color: Color(0xFF364152),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    Expanded(
                      child: isManual
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 12,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextField(
                                    controller: fromController,
                                    keyboardType: TextInputType.datetime,
                                    style: const TextStyle(fontSize: 13),
                                    decoration: InputDecoration(
                                      labelText: "From Date (DD/MM/YYYY)",
                                      hintText: "DD/MM/YYYY",
                                      labelStyle: const TextStyle(fontSize: 12),
                                      hintStyle: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF7A8290),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 12,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  TextField(
                                    controller: toController,
                                    keyboardType: TextInputType.datetime,
                                    style: const TextStyle(fontSize: 13),
                                    decoration: InputDecoration(
                                      labelText: "To Date (DD/MM/YYYY)",
                                      hintText: "DD/MM/YYYY",
                                      labelStyle: const TextStyle(fontSize: 12),
                                      hintStyle: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF7A8290),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : SfDateRangePicker(
                              backgroundColor: Colors.white,
                             
                              selectionMode: DateRangePickerSelectionMode.range,
                              selectionColor: const Color(0xFF304BA5),
                              startRangeSelectionColor: const Color(0xFF304BA5),
                              endRangeSelectionColor: const Color(0xFF304BA5),
                              rangeSelectionColor: const Color(0xFF304BA5).withOpacity(0.12),
                              todayHighlightColor: const Color(0xFF304BA5),
                              initialSelectedRange: tempStart != null &&
                                      tempEnd != null
                                  ? PickerDateRange(tempStart, tempEnd)
                                  : (tempStart != null
                                      ? PickerDateRange(tempStart, tempStart)
                                      : null),
                              headerStyle: const DateRangePickerHeaderStyle(
                                backgroundColor: Colors.white,
                                textAlign: TextAlign.center,
                             
                                textStyle: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              monthViewSettings:
                                  const DateRangePickerMonthViewSettings(
                                firstDayOfWeek: 1,
                                viewHeaderStyle: DateRangePickerViewHeaderStyle(
                                  backgroundColor: Colors.white,
                                ),
                              ),
                              monthCellStyle: const DateRangePickerMonthCellStyle(
                                textStyle: TextStyle(color: Colors.black87),
                              ),
                              onSelectionChanged:
                                  (DateRangePickerSelectionChangedArgs args) {
                                if (args.value is PickerDateRange) {
                                  setDialogState(() {
                                    tempStart = args.value.startDate;
                                    tempEnd = args.value.endDate ??
                                        args.value.startDate;
                                    if (tempStart != null) {
                                      fromController.text =
                                          "${tempStart!.day.toString().padLeft(2, '0')}/${tempStart!.month.toString().padLeft(2, '0')}/${tempStart!.year}";
                                    }
                                    if (tempEnd != null) {
                                      toController.text =
                                          "${tempEnd!.day.toString().padLeft(2, '0')}/${tempEnd!.month.toString().padLeft(2, '0')}/${tempEnd!.year}";
                                    }
                                  });
                                }
                              },
                            ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            onChanged?.call(null);
                            Navigator.pop(ctx);
                          },
                          child: const Text(
                            "Clear",
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            if (isManual) {
                              try {
                                List<String> d1 =
                                    fromController.text.trim().split('/');
                                List<String> d2 =
                                    toController.text.trim().split('/');

                                if (d1.length == 3 && d2.length == 3) {
                                  final s = DateTime(
                                    int.parse(d1[2]),
                                    int.parse(d1[1]),
                                    int.parse(d1[0]),
                                  );
                                  final e = DateTime(
                                    int.parse(d2[2]),
                                    int.parse(d2[1]),
                                    int.parse(d2[0]),
                                    23,
                                    59,
                                    59,
                                  );
                                  onChanged
                                      ?.call(DateTimeRange(start: s, end: e));
                                  Navigator.pop(ctx);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "Invalid date format! Use DD/MM/YYYY"),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Invalid date format! Use DD/MM/YYYY"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            } else {
                              if (tempStart != null) {
                                final end = tempEnd ?? tempStart!;
                                onChanged?.call(DateTimeRange(
                                  start: tempStart!,
                                  end: end,
                                ));
                              }
                              Navigator.pop(ctx);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF304BA5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                          child: const Text(
                            "Apply",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _getDateText() {
    if (selectedDateRange == null) {
      return hintText;
    }

    final start = selectedDateRange!.start;
    final end = selectedDateRange!.end;

    return '${start.day.toString().padLeft(2, '0')}/'
        '${start.month.toString().padLeft(2, '0')}/'
        '${start.year} - '
        '${end.day.toString().padLeft(2, '0')}/'
        '${end.month.toString().padLeft(2, '0')}/'
        '${end.year}';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 7),
          InkWell(
            onTap: () => _selectDateRange(context),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 39,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFD5D9DF),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _getDateText(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: selectedDateRange == null
                            ? const Color(0xFF7A8290)
                            : Colors.black87,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.calendar_month_outlined,
                    size: 17,
                    color: Color(0xFF697386),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DropdownFilterWidget extends StatelessWidget {
  final String heading;
  final String hintText;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;
  final double width;

  const DropdownFilterWidget({
    super.key,
    required this.heading,
    required this.hintText,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.width = 160,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 7),
          Container(
            height: 39,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFD5D9DF),
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedValue,
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  size: 19,
                  color: Colors.black87,
                ),
                hint: Text(
                  hintText,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7A8290),
                  ),
                ),
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                ),
                items: items.map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SearchableDropdownFilterWidget extends StatefulWidget {
  final String heading;
  final String hintText;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;
  final Future<void> Function()? onOpen;
  final bool isLoading;
  final double width;

  const SearchableDropdownFilterWidget({
    super.key,
    this.heading = '',
    required this.hintText,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.onOpen,
    this.isLoading = false,
    this.width = 160,
  });

  @override
  State<SearchableDropdownFilterWidget> createState() =>
      _SearchableDropdownFilterWidgetState();
}

class _SearchableDropdownFilterWidgetState
    extends State<SearchableDropdownFilterWidget> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  late TextEditingController _searchController;
  final FocusNode _searchFocusNode = FocusNode();
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void didUpdateWidget(covariant SearchableDropdownFilterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.items != oldWidget.items ||
        widget.isLoading != oldWidget.isLoading ||
        widget.selectedValue != oldWidget.selectedValue) {
      if (_overlayEntry != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _isOpen) {
            _overlayEntry?.markNeedsBuild();
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _closeOverlay();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _openOverlay() {
    if (_isOpen || !mounted) return;
    _searchController.clear();
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isOpen = true;
    });
    widget.onOpen?.call();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isOpen && mounted) {
        _searchFocusNode.requestFocus();
      }
    });
  }

  void _closeOverlay() {
    if (!_isOpen) return;
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() {
        _isOpen = false;
      });
    }
  }

  void _toggleOverlay() {
    if (_isOpen) {
      _closeOverlay();
    } else {
      _openOverlay();
    }
  }

  OverlayEntry _createOverlayEntry() {
    RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    Size size = renderBox?.size ?? Size(widget.width, 39);

    return OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _closeOverlay,
                child: const SizedBox.expand(),
              ),
            ),
            Positioned(
              width: size.width < 180 ? 180 : size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0.0, size.height + 4.0),
                child: Material(
                  elevation: 6.0,
                  shadowColor: Colors.black26,
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFD5D9DF)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 6,
                    ),
                    child: StatefulBuilder(
                      builder: (context, setOverlayState) {
                        final query =
                            _searchController.text.trim().toLowerCase();
                        final filtered = widget.items.where((item) {
                          return item.toLowerCase().contains(query);
                        }).toList();

                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 34,
                              margin: const EdgeInsets.only(
                                bottom: 6,
                                left: 2,
                                right: 2,
                                top: 2,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF4F6F9),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.search,
                                    size: 16,
                                    color: Color(0xFF7A8290),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: TextField(
                                      controller: _searchController,
                                      focusNode: _searchFocusNode,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.black87,
                                      ),
                                      decoration: const InputDecoration(
                                        isDense: true,
                                        hintText: 'Type to search...',
                                        hintStyle: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF7A8290),
                                        ),
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                      onChanged: (val) {
                                        setOverlayState(() {});
                                      },
                                    ),
                                  ),
                                  if (_searchController.text.isNotEmpty)
                                    InkWell(
                                      onTap: () {
                                        _searchController.clear();
                                        setOverlayState(() {});
                                      },
                                      child: const Icon(
                                        Icons.clear,
                                        size: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxHeight: 190,
                              ),
                              child: widget.isLoading
                                  ? Container(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      alignment: Alignment.center,
                                      child: const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Color(0xFF304BA5),
                                        ),
                                      ),
                                    )
                                  : filtered.isEmpty
                                  ? Container(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                      alignment: Alignment.center,
                                      child: const Text(
                                        'No matching results',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    )
                                  : ListView.separated(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemCount: filtered.length,
                                      separatorBuilder: (_, __) =>
                                          const SizedBox(height: 2),
                                      itemBuilder: (context, index) {
                                        final item = filtered[index];
                                        final isSelected =
                                            widget.selectedValue == item;

                                        return InkWell(
                                          onTap: () {
                                            widget.onChanged?.call(item);
                                            _closeOverlay();
                                          },
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? const Color(0xFFEBF3FE)
                                                  : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    item,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: isSelected
                                                          ? FontWeight.w600
                                                          : FontWeight.w400,
                                                      color: isSelected
                                                          ? const Color(
                                                              0xFF304BA5)
                                                          : Colors.black87,
                                                    ),
                                                  ),
                                                ),
                                                if (isSelected)
                                                  const Icon(
                                                    Icons.check_rounded,
                                                    size: 16,
                                                    color: Color(0xFF304BA5),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasValue =
        widget.selectedValue != null && widget.selectedValue!.isNotEmpty;

    return CompositedTransformTarget(
      link: _layerLink,
      child: SizedBox(
        width: widget.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.heading.isNotEmpty) ...[
              Text(
                widget.heading,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 7),
            ],
            InkWell(
              onTap: _toggleOverlay,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 39,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _isOpen
                        ? const Color(0xFF304BA5)
                        : const Color(0xFFD5D9DF),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        hasValue ? widget.selectedValue! : widget.hintText,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: hasValue
                              ? Colors.black87
                              : const Color(0xFF7A8290),
                          fontWeight:
                              hasValue ? FontWeight.w500 : FontWeight.w400,
                        ),
                      ),
                    ),
                    if (hasValue)
                      InkWell(
                        onTap: () {
                          widget.onChanged?.call(null);
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            Icons.close,
                            size: 15,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    Icon(
                      _isOpen
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 19,
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MultiSelectSearchableDropdownFilterWidget extends StatefulWidget {
  final String heading;
  final String hintText;
  final List<String> items;
  final List<String> selectedValues;
  final ValueChanged<List<String>>? onChanged;
  final double width;

  const MultiSelectSearchableDropdownFilterWidget({
    super.key,
    this.heading = '',
    required this.hintText,
    required this.items,
    required this.selectedValues,
    this.onChanged,
    this.width = 180,
  });

  @override
  State<MultiSelectSearchableDropdownFilterWidget> createState() =>
      _MultiSelectSearchableDropdownFilterWidgetState();
}

class _MultiSelectSearchableDropdownFilterWidgetState
    extends State<MultiSelectSearchableDropdownFilterWidget> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  late TextEditingController _searchController;
  final FocusNode _searchFocusNode = FocusNode();
  bool _isOpen = false;
  late List<String> _currentSelectedValues;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _currentSelectedValues = List<String>.from(widget.selectedValues);
  }

  @override
  void didUpdateWidget(covariant MultiSelectSearchableDropdownFilterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValues != oldWidget.selectedValues) {
      _currentSelectedValues = List<String>.from(widget.selectedValues);
      if (_overlayEntry != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _isOpen) {
            _overlayEntry?.markNeedsBuild();
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _closeOverlay();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _openOverlay() {
    if (_isOpen || !mounted) return;
    _currentSelectedValues = List<String>.from(widget.selectedValues);
    _searchController.clear();
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isOpen = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isOpen && mounted) {
        _searchFocusNode.requestFocus();
      }
    });
  }

  void _closeOverlay() {
    if (!_isOpen) return;
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() {
        _isOpen = false;
      });
    }
  }

  void _toggleOverlay() {
    if (_isOpen) {
      _closeOverlay();
    } else {
      _openOverlay();
    }
  }

  OverlayEntry _createOverlayEntry() {
    RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    Size size = renderBox?.size ?? Size(widget.width, 39);

    return OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _closeOverlay,
                child: const SizedBox.expand(),
              ),
            ),
            Positioned(
              width: size.width < 210 ? 210 : size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0.0, size.height + 4.0),
                child: Material(
                  elevation: 6.0,
                  shadowColor: Colors.black26,
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFD5D9DF)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 6,
                    ),
                    child: StatefulBuilder(
                      builder: (context, setOverlayState) {
                        final query =
                            _searchController.text.trim().toLowerCase();
                        final filtered = widget.items.where((item) {
                          return item.toLowerCase().contains(query);
                        }).toList();

                        final allFilteredSelected = filtered.isNotEmpty &&
                            filtered.every((item) =>
                                _currentSelectedValues.contains(item));

                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 34,
                              margin: const EdgeInsets.only(
                                bottom: 6,
                                left: 2,
                                right: 2,
                                top: 2,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF4F6F9),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.search,
                                    size: 16,
                                    color: Color(0xFF7A8290),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: TextField(
                                      controller: _searchController,
                                      focusNode: _searchFocusNode,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.black87,
                                      ),
                                      decoration: const InputDecoration(
                                        isDense: true,
                                        hintText: 'Search days...',
                                        hintStyle: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF7A8290),
                                        ),
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                      onChanged: (val) {
                                        setOverlayState(() {});
                                      },
                                    ),
                                  ),
                                  if (_searchController.text.isNotEmpty)
                                    InkWell(
                                      onTap: () {
                                        _searchController.clear();
                                        setOverlayState(() {});
                                      },
                                      child: const Icon(
                                        Icons.clear,
                                        size: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (widget.items.length > 2)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        if (allFilteredSelected) {
                                          for (var f in filtered) {
                                            _currentSelectedValues.remove(f);
                                          }
                                        } else {
                                          for (var f in filtered) {
                                            if (!_currentSelectedValues.contains(f)) {
                                              _currentSelectedValues.add(f);
                                            }
                                          }
                                        }
                                        widget.onChanged?.call(
                                            List<String>.from(_currentSelectedValues));
                                        setOverlayState(() {});
                                        setState(() {});
                                      },
                                      child: Text(
                                        allFilteredSelected
                                            ? 'Deselect All'
                                            : 'Select All',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF304BA5),
                                        ),
                                      ),
                                    ),
                                    if (_currentSelectedValues.isNotEmpty)
                                      InkWell(
                                        onTap: () {
                                          _currentSelectedValues.clear();
                                          widget.onChanged?.call([]);
                                          setOverlayState(() {});
                                          setState(() {});
                                        },
                                        child: const Text(
                                          'Clear',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.redAccent,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            const Divider(height: 8, thickness: 0.8),
                            ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxHeight: 190,
                              ),
                              child: filtered.isEmpty
                                  ? Container(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                      alignment: Alignment.center,
                                      child: const Text(
                                        'No matching results',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    )
                                  : ListView.separated(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemCount: filtered.length,
                                      separatorBuilder: (_, __) =>
                                          const SizedBox(height: 2),
                                      itemBuilder: (context, index) {
                                        final item = filtered[index];
                                        final isSelected = _currentSelectedValues
                                            .contains(item);

                                        return InkWell(
                                          onTap: () {
                                            if (isSelected) {
                                              _currentSelectedValues.remove(item);
                                            } else {
                                              _currentSelectedValues.add(item);
                                            }
                                            widget.onChanged?.call(
                                                List<String>.from(_currentSelectedValues));
                                            setOverlayState(() {});
                                            setState(() {});
                                          },
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? const Color(0xFFEBF3FE)
                                                  : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                  width: 20,
                                                  height: 20,
                                                  child: Checkbox(
                                                    value: isSelected,
                                                    activeColor:
                                                        const Color(0xFF304BA5),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4),
                                                    ),
                                                    onChanged: (_) {
                                                      if (isSelected) {
                                                        _currentSelectedValues.remove(item);
                                                      } else {
                                                        _currentSelectedValues.add(item);
                                                      }
                                                      widget.onChanged?.call(
                                                          List<String>.from(_currentSelectedValues));
                                                      setOverlayState(() {});
                                                      setState(() {});
                                                    },
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    item,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: isSelected
                                                          ? FontWeight.w600
                                                          : FontWeight.w400,
                                                      color: isSelected
                                                          ? const Color(
                                                              0xFF304BA5)
                                                          : Colors.black87,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _getDisplayText() {
    final values = _isOpen ? _currentSelectedValues : widget.selectedValues;
    if (values.isEmpty) {
      return widget.hintText;
    }
    if (values.length == 1) {
      return values.first;
    }
    if (values.length == 2) {
      return values.join(', ');
    }
    return "${values.length} Days Selected";
  }

  @override
  Widget build(BuildContext context) {
    final hasValue = widget.selectedValues.isNotEmpty ||
        (_isOpen && _currentSelectedValues.isNotEmpty);

    return CompositedTransformTarget(
      link: _layerLink,
      child: SizedBox(
        width: widget.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.heading.isNotEmpty) ...[
              Text(
                widget.heading,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 7),
            ],
            InkWell(
              onTap: _toggleOverlay,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 39,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _isOpen
                        ? const Color(0xFF304BA5)
                        : const Color(0xFFD5D9DF),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _getDisplayText(),
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: hasValue
                              ? Colors.black87
                              : const Color(0xFF7A8290),
                          fontWeight:
                              hasValue ? FontWeight.w500 : FontWeight.w400,
                        ),
                      ),
                    ),
                    if (hasValue)
                      InkWell(
                        onTap: () {
                          _currentSelectedValues.clear();
                          widget.onChanged?.call([]);
                          setState(() {});
                          if (_overlayEntry != null) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (mounted && _isOpen) {
                                _overlayEntry?.markNeedsBuild();
                              }
                            });
                          }
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            Icons.close,
                            size: 15,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    Icon(
                      _isOpen
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 19,
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChipFilterWidget extends StatelessWidget {
  final String heading;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;

  const ChipFilterWidget({
    super.key,
    required this.heading,
    required this.items,
    this.selectedValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final cleanItems = items.where((item) {
      final t = item.trim().toLowerCase();
      final h = heading.trim().toLowerCase();
      return t.isNotEmpty &&
          t != h &&
          t != 'select $h' &&
          t != 'region' &&
          t != 'all' &&
          t != 'none';
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 7),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: cleanItems.map((item) {
            final bool isSelected = selectedValue == item;

            return InkWell(
              onTap: () {
                if (isSelected) {
                  onChanged?.call(null);
                } else {
                  onChanged?.call(item);
                }
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFE7F4FF) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF3150A8)
                        : const Color(0xFFD5D9DF),
                  ),
                ),
                child: Text(
                  item,
                  style: TextStyle(
                    fontSize: 12,
                    color:
                        isSelected ? const Color(0xFF3150A8) : Colors.black87,
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class PillTextFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final double width;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;

  const PillTextFieldWidget({
    super.key,
    this.controller,
    required this.hintText,
    this.width = 160,
    this.onChanged,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFD5D9DF),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      alignment: Alignment.centerLeft,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          isDense: true,
          hintText: hintText,
          hintStyle: const TextStyle(
            fontSize: 12,
            color: Color(0xFF7A8290),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}

class ChipWithQtyWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final TextEditingController? qtyController;
  final VoidCallback onTap;
  final ValueChanged<String>? onQtyChanged;

  const ChipWithQtyWidget({
    super.key,
    required this.title,
    required this.isSelected,
    this.qtyController,
    required this.onTap,
    this.onQtyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 38,
        padding: EdgeInsets.only(
          left: 14,
          right: isSelected ? 6 : 14,
          top: 4,
          bottom: 4,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F1FD) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF2E63E6) : const Color(0xFFD5D9DF),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? const Color(0xFF2E63E6) : Colors.black87,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Container(
                width: 52,
                height: 25,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: const Color(0xFFB5CFFB),
                  ),
                ),
                alignment: Alignment.center,
                child: TextField(
                  controller: qtyController,
                  onChanged: onQtyChanged,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black87,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    hintText: 'Qty',
                    hintStyle: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF7A8290),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class SelectableChipWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const SelectableChipWidget({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F1FD) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF2E63E6) : const Color(0xFFD5D9DF),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? const Color(0xFF2E63E6) : Colors.black87,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DropdownPillWidget extends StatelessWidget {
  final String hintText;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;
  final double width;

  const DropdownPillWidget({
    super.key,
    required this.hintText,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.width = 175,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 39,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFD5D9DF),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedValue,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 19,
            color: Colors.black87,
          ),
          hint: Text(
            hintText,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF7A8290),
            ),
          ),
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black87,
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
