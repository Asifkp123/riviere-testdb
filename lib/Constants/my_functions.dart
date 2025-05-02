
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

callNext(var className, var context) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => className),
  );
}
callNextReplacement(var className, var context){
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => className),
  );
}
void pushAndRemoveUntil(var className, BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (context) => className),
        (Route<dynamic> route) => false,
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
      content: Text(message),
      backgroundColor: Colors.red,
      duration: const Duration(seconds: 2),
    ),
  );

}

bool isBusy = false;
Future<void> runOnce(Function action) async {
  if (isBusy) return;
  isBusy = true;
  await action();
  isBusy = false;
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
var weekdayFormat  = DateFormat('EEEE');
var outputDateFormat1 = DateFormat('dd/MM/yyyy');
var outputDateTimeFormat = DateFormat('dd-MM-yyyy hh:mm aa');
var outputDateTimeInvoiceFormat = DateFormat("MMM d, y 'at' h:mm a");
var outputTimeFormat = DateFormat("h:mm a");
String capitalizeFirstLetter(String text) {
  if (text.isEmpty) return ''; // Handle empty string
  return text[0].toUpperCase() + text.substring(1).toLowerCase();
}
String amountFormat(double totalCollection) {
  return NumberFormat('#,##,###.##').format(totalCollection);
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
          Text('Exit App',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
            ),
          ),
        ],
      ),
      content: const Text(
        'Are you sure you want to exit the application?',
        style: TextStyle(fontSize: 16,fontFamily: "Poppins"),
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
          onPressed: () =>  exit(0),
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
    lastDate:lastDate,
    firstDate:firstDate,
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
        capitalizedText =
            newValue.text.substring(0, leadingSpaces) +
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

