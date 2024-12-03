import 'package:flutter/material.dart';
Widget normalViewScreen() {
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: 4,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRouteHeader(),
                  const SizedBox(height: 10),
                  _buildDayRow(),
                  // SizedBox(height: 16),
                  _buildDataRow(),
                ],
              ),
            ),
          );
        },

      ),
    ],
  );
}

Widget _buildRouteHeader() {
  return Row(
    children: [
      CircleAvatar(
        radius: 20,
        backgroundColor: const Color(0x26008ED0),
        child: Image.asset(
          'assets/icons/route-03New.png',
          fit: BoxFit.contain,
          scale: 2.5,
          color: const Color(0xFF008ED0),
        ),
      ),
      const SizedBox(width: 12),
      const Text(
        'Route 102',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF111111),
        ),
      ),
    ],
  );
}

Widget _buildDayRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Image.asset(
        'assets/icons/user-group.png',
        fit: BoxFit.contain,
        scale: 3,
      ),
      ...['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Sat']
          .map((day) => Text(
        day,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF545454),
        ),
      ))
          ,
    ],
  );
}

Widget _buildDataRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Image.asset(
        'assets/icons/calender.png',
        fit: BoxFit.contain,
        scale: 3,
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
    children: [
      Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF008ED0),
        ),
      ),
    ],
  );
}

