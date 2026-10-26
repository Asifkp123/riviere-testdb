import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Constants/myColors.dart';

class AppDateButton extends StatelessWidget {
  final DateTime? fromDate;
  final DateTime? toDate;
  final Function(DateTime? fromDate, DateTime? toDate) onDateRangeSelected;
  final VoidCallback? onClear;
  final String label;
  final DateTime? maxDate;
  final DateTime? minDate;

  const AppDateButton({
    super.key,
    required this.fromDate,
    required this.toDate,
    required this.onDateRangeSelected,
    this.onClear,
    this.label = "Select Period",
    this.maxDate,
    this.minDate,
  });

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return "$day/$month/${date.year}";
  }

  String _getDisplayText() {
    if (fromDate != null && toDate != null) {
      if (fromDate!.year == toDate!.year &&
          fromDate!.month == toDate!.month &&
          fromDate!.day == toDate!.day) {
        return _formatDate(fromDate!);
      }
      return "${_formatDate(fromDate!)} - ${_formatDate(toDate!)}";
    } else if (fromDate != null) {
      return _formatDate(fromDate!);
    }
    return label;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            bool isManual = false;

            final startController = TextEditingController(
              text: fromDate != null ? _formatDate(fromDate!) : "",
            );
            final endController = TextEditingController(
              text: toDate != null ? _formatDate(toDate!) : "",
            );

            DateTime? selectedStart = fromDate;
            DateTime? selectedEnd = toDate;

            String? startError;
            String? endError;

            return StatefulBuilder(
              builder: (context, setState) {
                DateTime? parseDate(String text) {
                  try {
                    final parts = text.trim().split('/');
                    if (parts.length != 3) return null;
                    final day = int.parse(parts[0]);
                    final month = int.parse(parts[1]);
                    final year = int.parse(parts[2]);
                    if (month < 1 || month > 12) return null;
                    if (day < 1 || day > 31) return null;
                    if (year < 2000 || year > 2100) return null;
                    return DateTime(year, month, day);
                  } catch (_) {
                    return null;
                  }
                }

                return AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isManual ? "Enter Dates" : "Select Date",
                        style: const TextStyle(fontSize: 16),
                      ),
                      IconButton(
                        icon: Icon(
                          isManual ? Icons.calendar_month : Icons.edit,
                          color: Colors.blue,
                        ),
                        onPressed: () {
                          setState(() {
                            isManual = !isManual;
                            startError = null;
                            endError = null;
                          });
                        },
                      ),
                    ],
                  ),
                  content: SizedBox(
                    height: 300,
                    width: 320,
                    child: isManual
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 20),
                              TextField(
                                controller: startController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(8),
                                  DateInputFormatter(),
                                ],
                                decoration: InputDecoration(
                                  labelText: "From Date (DD/MM/YYYY)",
                                  hintText: "01/01/2025",
                                  errorText: startError,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() => startError = null);
                                },
                              ),
                              const SizedBox(height: 20),
                              TextField(
                                controller: endController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(8),
                                  DateInputFormatter(),
                                ],
                                decoration: InputDecoration(
                                  labelText: "To Date (DD/MM/YYYY)",
                                  hintText: "30/01/2025",
                                  errorText: endError,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() => endError = null);
                                },
                              ),
                            ],
                          )
                        : SfDateRangePicker(
                            selectionMode: DateRangePickerSelectionMode.range,
                            onSelectionChanged: (args) {
                              if (args.value is PickerDateRange) {
                                final PickerDateRange range = args.value;
                                selectedStart = range.startDate;
                                selectedEnd = range.endDate ?? range.startDate;
                              }
                            },
                            initialSelectedRange: PickerDateRange(
                              selectedStart,
                              selectedEnd,
                            ),
                            minDate: minDate,
                            maxDate: maxDate ?? DateTime.now(),
                          ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        if (onClear != null) {
                          onClear!();
                        } else {
                          onDateRangeSelected(null, null);
                        }
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Clear",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        if (isManual) {
                          final start = parseDate(startController.text);
                          final end = parseDate(endController.text);

                          bool hasError = false;

                          if (start == null) {
                            setState(() => startError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (end == null) {
                            setState(() => endError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (!hasError && end!.isBefore(start!)) {
                            setState(() => endError = "End date must be after start date");
                            hasError = true;
                          }
                          if (!hasError && start!.isAfter(DateTime.now())) {
                            setState(() => startError = "Start date cannot be future date");
                            hasError = true;
                          }

                          if (hasError) return;

                          selectedStart = start;
                          selectedEnd = end;
                        }

                        onDateRangeSelected(selectedStart, selectedEnd);
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "OK",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              spreadRadius: 1,
              blurRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calendar_month, color: grey5454, size: 20),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                _getDisplayText(),
                style: const TextStyle(fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll('/', '');

    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
