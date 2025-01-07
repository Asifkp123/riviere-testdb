import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Providers/MainProvider.dart';
Widget buildRouteHeader() {
  return Row(
    children: [
      Container(
        padding: const EdgeInsets.all(5),
        width: 35,
        height: 35,
        decoration: const BoxDecoration(
          color: Color(0x26008ED0),
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          'assets/icons/route-03New.png',
          fit: BoxFit.contain,
          color: const Color(0xFF008ED0),
        ),
      ),

      const SizedBox(width: 10),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Route 102',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111111),
            ),
          ),

        ],
      ),
    ],
  );
}

Widget buildDaysHeader() {
  return Padding(
    padding: const EdgeInsets.only(left: 3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 9),
          child: Center(
            child:
            Image.asset(
              'assets/icons/calender.png',
              fit: BoxFit.cover,
              scale: 3.5,
            ),
          ),
        ),

        ...['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Sat']
            .map((day) => Padding(
          padding: const EdgeInsets.only(right: 1),
          child: Text(
            day,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
            ),
          ),
        ))
      ],
    ),
  );
}


Widget buildDataRow() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Center(
        child: Image.asset(
          'assets/icons/user-group.png',
          fit: BoxFit.cover,
          scale: 3.6,
        ),
      ),
      buildDataColumn('120'),
      buildDataColumn('80'),
      buildDataColumn('60'),
      buildDataColumn('80'),
      buildDataColumn('50'),
      buildDataColumn('30'),
    ],
  );
}

Widget buildDataColumn(String text) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(right: 3),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF008ED0),
          ),
        ),
      ),
    ],
  );
}
