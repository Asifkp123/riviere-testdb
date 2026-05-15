import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../Widgets/textWidget/texts_Widget.dart';
import 'fontSize.dart';
import 'fontWeights.dart';
import 'myColors.dart';

void hideKeyboard(context) {
  FocusScope.of(context).requestFocus(FocusNode());
}

callNext(var className, var context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => className),
  );
}

callNextReplacement(var className, var context) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => className),
  );
}

void pushAndRemoveUntil(var className, BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (context) => className),
    (Route<dynamic> route) => false,
  );
}

callNextReplace(var className, var context) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => className),
    (route) => route.isFirst,
  );
}

back(var context) {
  Navigator.pop(context);
}

void finish(context) {
  Navigator.pop(context);
}

void whatsappLaunch({@required number, @required message}) async {
  String url = "whatsapp://send?phone=$number&text=$message";
  await canLaunch(url) ? launch(url) : print("can't open whatsapp");
}

void launchMaps(double latitude, double longitude) async {
  final googleMapsUrl = 'https://www.google.com/maps?q=$latitude,$longitude';

  if (await canLaunch(googleMapsUrl)) {
    await launch(googleMapsUrl);
  } else {
    throw 'Could not open the map.';
  }
}

void showSnackbar(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Center(child: Text(message)),
      backgroundColor: Colors.red,
      duration: const Duration(seconds: 2),
    ),
  );
}

void showSuccessSnackbar(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Center(child: Text(message)),
      backgroundColor: Colors.green,
      duration: const Duration(seconds: 2),
    ),
  );
}

bool isBusy = false;
Future<void> runOnce(Function() action) async {
  if (isBusy) return;
  isBusy = true;

  try {
    await action();
  } catch (error) {
    // Handle specific errors if needed
    print('Navigation error: $error');
    // Could show user-friendly error message
    rethrow; // Re-throw so caller can handle it too
  } finally {
    // Always runs - ensures button works again
    await Future.delayed(const Duration(milliseconds: 200));
    isBusy = false;
  }
}

void showGreenSnackbar(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.green,
      duration: const Duration(seconds: 2),
    ),
  );
}

var outputDateFormat = DateFormat('dd-MM-yyyy');
var weekdayFormat = DateFormat('EEEE');
var outputDateFormat1 = DateFormat('dd/MM/yyyy');
var outputDateTimeFormat = DateFormat('dd-MM-yyyy hh:mm aa');
var outputDateTimeInvoiceFormat = DateFormat("MMM d, y 'at' h:mm a");
var outputTimeFormat = DateFormat("h:mm a");
String capitalizeFirstLetter(String text) {
  if (text.isEmpty) return ''; // Handle empty string
  return text[0].toUpperCase() + text.substring(1).toLowerCase();
}

String amountFormat(double totalCollection) {
  return NumberFormat('#,##0.0000').format(totalCollection);
}

Future<bool?> showExitDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false, // User must tap button to close dialog
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      title: const Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Colors.amber),
          SizedBox(width: 10),
          Text(
            'Exit App',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      content: const Text(
        'Are you sure you want to exit the application?',
        style: TextStyle(fontSize: 16, fontFamily: "Poppins"),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(
            'Cancel',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 16,
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red[400],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () => exit(0),
          child: const Text(
            'Exit',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
        ),
      ],
      actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
    ),
  );
}

Future<void> selectDateDialogue({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  Color? iconColor,
  Function(DateTime)? onDateSelected,
}) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    lastDate: lastDate,
    firstDate: firstDate,
    initialDate: initialDate,
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: iconColor != null
              ? ColorScheme.light(primary: iconColor)
              : Theme.of(context).colorScheme,
        ),
        child: child!,
      );
    },
  );

  if (pickedDate != null) {
    if (onDateSelected != null) {
      onDateSelected(pickedDate);
    }
  }
  return;
}

Future<void> showCalendarRangeAlert({
  required BuildContext context,
  required DateTime firstDate,
  required DateTime lastDate,
  required DateTime initialStartDate,
  required DateTime initialEndDate,
  required Function(DateTime start, DateTime end) onConfirm,
  required Function() onCancel,
}) async {
  DateTime? rangeStart = initialStartDate;
  DateTime? rangeEnd = initialEndDate;
  DateTime focusedDay = initialStartDate;

  await showDialog(
    context: context,
    builder: (context) {
      bool isManual = false;
      String? startError;
      String? endError;

      final startController = TextEditingController(
        text: rangeStart != null
            ? "${rangeStart!.day.toString().padLeft(2, '0')}/${rangeStart!.month.toString().padLeft(2, '0')}/${rangeStart!.year}"
            : "",
      );
      final endController = TextEditingController(
        text: rangeEnd != null
            ? "${rangeEnd!.day.toString().padLeft(2, '0')}/${rangeEnd!.month.toString().padLeft(2, '0')}/${rangeEnd!.year}"
            : "",
      );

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

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(isManual ? "Enter Dates" : "Select Date Range"),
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
              width: 360,
              height: context.height / 2,
              child: isManual
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 20),

                        // From Date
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
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.blue),
                            ),
                          ),
                          onChanged: (_) {
                            setState(() => startError = null);
                          },
                        ),

                        const SizedBox(height: 20),

                        // To Date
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
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.blue),
                            ),
                          ),
                          onChanged: (_) {
                            setState(() => endError = null);
                          },
                        ),
                      ],
                    )
                  : TableCalendar(
                      firstDay: firstDate,
                      lastDay: lastDate,
                      focusedDay: focusedDay,
                      rangeSelectionMode: RangeSelectionMode.toggledOn,
                      rangeStartDay: rangeStart,
                      rangeEndDay: rangeEnd,
                      onDaySelected: (selectedDay, focused) {
                        setState(() {
                          focusedDay = focused;
                        });
                      },
                      onRangeSelected: (start, end, focused) {
                        setState(() {
                          rangeStart = start;
                          rangeEnd = end;
                          focusedDay = focused;
                        });
                      },
                      calendarStyle: CalendarStyle(
                        rangeHighlightColor: Colors.blue.withOpacity(0.15),
                        rangeStartDecoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        rangeEndDecoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        todayDecoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  onCancel();
                },
                child: const Text("CANCEL"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (isManual) {
                    // Manual validation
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
                      setState(
                          () => endError = "End date must be after start date");
                      hasError = true;
                    }
                    if (!hasError && start!.isAfter(DateTime.now())) {
                      setState(() =>
                          startError = "Start date cannot be future date");
                      hasError = true;
                    }
                    if (hasError) return;

                    Navigator.pop(context);
                    onConfirm(start!, end!);
                  } else {
                    // Picker validation
                    if (rangeStart == null && rangeEnd == null) return;
                    DateTime finalStart = rangeStart ?? rangeEnd!;
                    DateTime finalEnd = rangeEnd ?? rangeStart!;
                    Navigator.pop(context);
                    onConfirm(finalStart, finalEnd);
                  }
                },
                child: const Text("APPLY"),
              ),
            ],
          );
        },
      );
    },
  );
}

String _fmt(DateTime d) => "${d.day.toString().padLeft(2, '0')}/"
    "${d.month.toString().padLeft(2, '0')}/"
    "${d.year}";

Widget buildHorizontalCalendarGM({
  required BuildContext context,
  required DateTime selectedDate,
  required DateTime currentMonth,
  required Function(DateTime) onDateSelected,
  required void Function(DateTime newMonth) onMonthChanged,
  required ScrollController scrollController,
}) {
  // Generates a list of all dates in the given month
  List<DateTime> generateDateList(DateTime month) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    return List<DateTime>.generate(daysInMonth, (index) {
      return DateTime(month.year, month.month, index + 1);
    });
  }

  // Compares dates without time
  bool isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  // Generate the list of days for the given month
  List<DateTime> dateList = generateDateList(currentMonth);

  void scrollToSelectedDate() {
    final selectedIndex =
        dateList.indexWhere((d) => isSameDate(d, selectedDate));
    if (selectedIndex != -1 && scrollController.hasClients) {
      try {
        double itemWidth = 60.0 + 10.0; // width + horizontal margin (5 + 5)
        double screenWidth = MediaQuery.of(context).size.width;
        double scrollTo =
            (selectedIndex * itemWidth) - (screenWidth / 2) + (itemWidth / 2);
        scrollController.jumpTo(
          scrollTo.clamp(0, scrollController.position.maxScrollExtent),
        );
      } catch (e) {
        // Ignore or log if needed
      }
    }
  }

  WidgetsBinding.instance.addPostFrameCallback((_) => scrollToSelectedDate());

  return Column(
    children: [
      // Month navigation row
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 12),
              onPressed: () {
                final newMonth =
                    DateTime(currentMonth.year, currentMonth.month - 1);
                onMonthChanged(newMonth);
              },
            ),
            Text_Widget(
              text: DateFormat.yMMMM().format(currentMonth),
              fontSize: font14,
              fontweight: wt600,
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 12),
              onPressed: () {
                final newMonth =
                    DateTime(currentMonth.year, currentMonth.month + 1);
                onMonthChanged(newMonth);
              },
            ),
          ],
        ),
      ),

      // Date selector
      SizedBox(
        height: 65,
        child: ListView.builder(
          controller: scrollController,
          scrollDirection: Axis.horizontal,
          itemCount: dateList.length,
          itemBuilder: (context, index) {
            DateTime date = dateList[index];
            bool isSelected = isSameDate(date, selectedDate);
            bool isFuture = date.isAfter(DateTime.now());
            bool isPastOrToday = !isFuture;

            return GestureDetector(
              onTap: isPastOrToday ? () => onDateSelected(date) : null,
              child: Container(
                width: 60,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isSelected
                        ? [
                            Colors.blue.shade100,
                            Colors.blue.shade200,
                            Colors.white
                          ]
                        : [Colors.transparent, Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      DateFormat.d().format(date),
                      style: TextStyle(
                        fontSize: 16,
                        color: isSelected
                            ? Colors.blue.shade700
                            : isFuture
                                ? Colors.grey.withOpacity(0.5)
                                : Colors.black,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    Text(
                      DateFormat.E().format(date),
                      style: TextStyle(
                        fontSize: 16,
                        color: isSelected
                            ? Colors.blue.shade700
                            : isFuture
                                ? Colors.grey.withOpacity(0.5)
                                : Colors.black,
                      ),
                    ),
                    if (isSelected)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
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
}

Widget buildHorizontalCalendar({
  required BuildContext context,
  required String staffRegion,
  required DateTime selectedDate,
  required DateTime currentMonth,
  required Function(DateTime) onDateSelected,
  required void Function(DateTime newMonth) onMonthChanged,
  required ScrollController scrollController,
}) {
  // Generates a list of all dates in the given month
  List<DateTime> generateDateList(DateTime month) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    return List<DateTime>.generate(daysInMonth, (index) {
      return DateTime(month.year, month.month, index + 1);
    });
  }

  // Compares dates without time
  bool isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  // Generate the list of days for the given month
  List<DateTime> dateList = generateDateList(currentMonth);

  void scrollToSelectedDate() {
    final selectedIndex =
        dateList.indexWhere((d) => isSameDate(d, selectedDate));
    if (selectedIndex != -1 && scrollController.hasClients) {
      try {
        double itemWidth = 60.0 + 10.0; // width + horizontal margin (5 + 5)
        double screenWidth = MediaQuery.of(context).size.width;
        double scrollTo =
            (selectedIndex * itemWidth) - (screenWidth / 2) + (itemWidth / 2);
        scrollController.jumpTo(
          scrollTo.clamp(0, scrollController.position.maxScrollExtent),
        );
      } catch (e) {
        // Ignore or log if needed
      }
    }
  }

  WidgetsBinding.instance.addPostFrameCallback((_) => scrollToSelectedDate());

  return Column(
    children: [
      // Month navigation row
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 12),
              onPressed: () {
                final newMonth =
                    DateTime(currentMonth.year, currentMonth.month - 1);
                onMonthChanged(newMonth);
              },
            ),
            Text_Widget(
              text: DateFormat.yMMMM().format(currentMonth),
              fontSize: font14,
              fontweight: wt600,
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 12),
              onPressed: () {
                final newMonth =
                    DateTime(currentMonth.year, currentMonth.month + 1);
                onMonthChanged(newMonth);
              },
            ),
          ],
        ),
      ),

      // Date selector
      SizedBox(
        height: 65,
        child: ListView.builder(
          controller: scrollController,
          scrollDirection: Axis.horizontal,
          itemCount: dateList.length,
          itemBuilder: (context, index) {
            DateTime date = dateList[index];
            bool isSelected = isSameDate(date, selectedDate);
            bool isFuture = date.isAfter(DateTime.now());
            bool isPastOrToday = !isFuture;

            return GestureDetector(
              onTap: isPastOrToday ? () => onDateSelected(date) : null,
              child: Container(
                width: 60,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isSelected
                        ? [
                            Colors.blue.shade100,
                            Colors.blue.shade200,
                            Colors.white
                          ]
                        : [Colors.transparent, Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      DateFormat.d().format(date),
                      style: TextStyle(
                        fontSize: 16,
                        color: isSelected
                            ? Colors.blue.shade700
                            : isFuture
                                ? Colors.grey.withOpacity(0.5)
                                : Colors.black,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    Text(
                      DateFormat.E().format(date),
                      style: TextStyle(
                        fontSize: 16,
                        color: isSelected
                            ? Colors.blue.shade700
                            : isFuture
                                ? Colors.grey.withOpacity(0.5)
                                : Colors.black,
                      ),
                    ),
                    if (isSelected)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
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
}

class CapitalizeFirstLetterFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    String capitalizedText = newValue.text;

    // Find the first non-space character and capitalize it
    final trimmedText = newValue.text.trimLeft();
    if (trimmedText.isNotEmpty) {
      final leadingSpaces = newValue.text.length - trimmedText.length;
      if (leadingSpaces < newValue.text.length) {
        capitalizedText = newValue.text.substring(0, leadingSpaces) +
            trimmedText[0].toUpperCase() +
            (trimmedText.length > 1 ? trimmedText.substring(1) : '');
      }
    }

    return TextEditingValue(
      text: capitalizedText,
      selection: newValue.selection,
    );
  }

  String amountFormat(double totalCollection) {
    return NumberFormat('#,##,###.##').format(totalCollection);
  }
}

void showEnquiryAlert(
  BuildContext context, {
  required String title,
  required String message,
}) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 16,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Text(
        message,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
          height: 1.4,
        ),
      ),
      actions: [
        SizedBox(
          width: double.infinity,
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              'OK',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
      backgroundColor: Colors.white,
      elevation: 8,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
  );
}

void showRoomAlreadyEnquiredAlert(
  BuildContext context,
) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        'Room Enquiry Status',
        style: GoogleFonts.poppins(
          fontSize: 16,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'This room already has a customer',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: Text(
                  'OK',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
      backgroundColor: Colors.white,
      elevation: 8,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
  );
}

void showOverlayNotification(
    BuildContext context, String message, Color color) {
  final overlay = Overlay.of(context);
  final overlayEntry = OverlayEntry(
    builder: (ctx) => Positioned(
      top: 50, // distance from top of screen
      left: 20,
      right: 20,
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        color: color,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            message,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ),
    ),
  );

  // Insert into overlay
  overlay.insert(overlayEntry);

  // Remove after 3 seconds
  Future.delayed(const Duration(seconds: 3), () {
    overlayEntry.remove();
  });
}

String categoryToRequestStatus(String category) {
  const statusMap = {
    'Picked Up': "PICKED_UP",
    'Pending': "SERVICE_PENDING",
    'In Progress': "IN_PROGRESS",
    'Postponed': "POSTPONED",
    'Serviced': "SERVICED",
    'Return': "RETURNED_FROM_STORE",
    'All': "All",
  };

  return statusMap[category] ?? "";
}

extension MediaQueryValues on BuildContext {
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
}

void showWarningSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Center(
        child: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      backgroundColor: Colors.red,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      duration: const Duration(seconds: 3),
    ),
  );
}

void showToast(String message) {
  Fluttertoast.showToast(
    msg: message,
    backgroundColor: Colors.red,
    textColor: Colors.white,
    gravity: ToastGravity.TOP,
    timeInSecForIosWeb: 3,
    toastLength: Toast.LENGTH_SHORT,
  );
}

void showToastGreen(String message) {
  Fluttertoast.showToast(
    msg: message,
    backgroundColor: Colors.green,
    textColor: Colors.white,
    gravity: ToastGravity.TOP,
    toastLength: Toast.LENGTH_SHORT,
  );
}

void showToastGrey(String message, Color color) {
  Fluttertoast.cancel(); // prevent stacking

  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.TOP,
    backgroundColor: color,
    textColor: Colors.white,
    fontSize: 14,
  );
}
