import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'route_details_screen.dart';
Widget normalViewScreen(BuildContext context,String addedById,
    String addedByName,
    String addedByPhone,String addedRegion) {

  List<String> route = ["102", "104", "106", "108"];
  return ListView.builder(
    itemCount: route.length,
    itemBuilder: (BuildContext context, int index) {
      return _buildRouteCard(route[index], context,addedById,addedByName,addedByPhone,addedRegion); // Pass route[index] as a String
    },
  );
}

Widget _buildRouteCard(String routeNumber, BuildContext context,String addedById,
    String addedByName,
    String addedByPhone,String addedRegion) {
  return InkWell(
    onTap: () {
      callNext( RouteDetailsScreen(addedById: addedById, addedByName: addedByName, addedByPhone: addedByPhone,addedRegion: addedRegion,), context);
    },
    child: Container(
      padding: const EdgeInsets.only(top: 14, bottom: 14, left: 16, right: 16),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRouteHeader(routeNumber), // Pass the route number here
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

Widget _buildRouteHeader(String routeNumber) {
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
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(text:
            'Route $routeNumber', // Display the route number dynamically
              fontSize: 18,
              fontweight: FontWeight.w500,
              color:black1111,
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
              child: Text_Widget(text:
                        day,
              fontSize: 16,
              fontweight: FontWeight.w500,
              color:grey5454,
                        ),
                      ),
            )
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
        child: Text_Widget(text:
          text,
            fontSize: 16,
            fontweight: FontWeight.w500,
            color: blue8ED0,
          ),
        ),

    ],
  );
}
