
import 'package:flutter/material.dart';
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
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.red,
      content: Text(message),
    ),
  );
}
void showGreenSnackbar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.green,
      content: Text(message),
    ),
  );
}
var outputDateFormat = DateFormat('dd-MM-yyyy');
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