import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'route_details_screen.dart';
Widget normalViewScreen(BuildContext context) {
  return SingleChildScrollView(
    child: Column(
      children: List.generate(4, (index) => _buildRouteCard(index, context)),
    ),
  );
}

Widget _buildRouteCard(int index,BuildContext context) {
  return InkWell(
    onTap: (){
       callNext(const RouteDetailsScreen(), context);
    },
    child: Container(
      padding: const EdgeInsets.only(top: 14,bottom: 14,left: 16,right: 16),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          _buildRouteHeader(),
          sizedBoxHT10,
          Column(
            children: [
              _buildDaysHeader(),
              _buildDataRow(),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _buildRouteHeader() {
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

Widget _buildDaysHeader() {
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

Widget _buildDataRow() {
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
      _buildDataColumn('120'),
      _buildDataColumn('80'),
      _buildDataColumn('60'),
      _buildDataColumn('80'),
      _buildDataColumn('50'),
      _buildDataColumn('30'),
    ],
  );
}

Widget _buildDataColumn(String text) {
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

