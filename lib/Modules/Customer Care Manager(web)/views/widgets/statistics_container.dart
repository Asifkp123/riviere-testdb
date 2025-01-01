import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class StatisticsContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 30,
          ),
          // Donut Chart
          Stack(
            children: [
              SizedBox(
                width: 178,
                height: 178,
                child: PieChart(
                  PieChartData(
                    sections: _buildChartSections(),
                    centerSpaceRadius: 69,
                    sectionsSpace: 0,
                    borderData: FlBorderData(
                      show: true,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 55,
                left: 65,
                child: Column(
                  children: const [
                    Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "522",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),
          // Call Type List
          _buildCallTypeTable(),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildChartSections() {
    return [
      PieChartSectionData(
        value: 20,
        color: Color(0xFF3B82F6),
        radius: 44,
        showTitle: true,
        title: '20 %',
        titleStyle: TextStyle(
            color: whiteFFFF, fontSize: 9, fontWeight: FontWeight.w400),
      ),
      PieChartSectionData(
        value: 20,
        color: Color(0xFF22C55E),
        radius: 44,
        showTitle: true,
        title: '20 %',
        titleStyle: TextStyle(
            color: whiteFFFF, fontSize: 9, fontWeight: FontWeight.w400),
      ),
      PieChartSectionData(
        value: 19,
        color: Color(0xFFFFAB08),
        radius: 44,
        showTitle: true,
        title: '19 %',
        titleStyle: TextStyle(
            color: whiteFFFF, fontSize: 9, fontWeight: FontWeight.w400),
      ),
      PieChartSectionData(
        value: 20,
        color: Color(0xFFEF4444),
        radius: 44,
        showTitle: true,
        title: '20 %',
        titleStyle: TextStyle(
            color: whiteFFFF, fontSize: 9, fontWeight: FontWeight.w400),
      ),
      PieChartSectionData(
        value: 13,
        color: Color(0xFFFF7316),
        radius: 44,
        showTitle: true,
        title: '13 %',
        titleStyle: TextStyle(
            color: whiteFFFF, fontSize: 9, fontWeight: FontWeight.w400),
      ),
      PieChartSectionData(
        value: 10.93,
        color: Color(0xFF8E24FF),
        radius: 44,
        showTitle: true,
        title: '10.99 %',
        titleStyle: TextStyle(
            color: whiteFFFF, fontSize: 9, fontWeight: FontWeight.w400),
      ),
      PieChartSectionData(
        value: 5,
        color: Color(0xFFFF947A),
        radius: 44,
        showTitle: true,
        title: '5 %',
        titleStyle: TextStyle(
            color: whiteFFFF, fontSize: 9, fontWeight: FontWeight.w400),
      ),
    ];
  }

  Widget _buildCallTypeTable() {
    final List<Map<String, dynamic>> callData = [
      {
        "label": "Tickets Raised",
        "color": Color(0xFF59C4FB),
        "total": 130,
        "resolved": 100,
        "pending": 30,
      },
      {
        "label": "Phone Orders",
        "color": Color(0xFF22C55E),
        "total": 140,
        "resolved": 100,
        "pending": 40,
      },
      {
        "label": "Location Shifted",
        "color": Color(0xFFEF4444),
        "total": 40,
        "resolved": 20,
        "pending": 20,
      },
      {
        "label": "On vacation",
        "color": Color(0xFFFF7316),
        "total": 35,
        "resolved": 30,
        "pending": 5,
      },
      {
        "label": "Split Account",
        "color": Color(0xFF8E24FF),
        "total": 145,
        "resolved": 100,
        "pending": 45,
      },
      {
        "label": "Other",
        "color": Color(0xFFFF947A),
        "total": 10,
        "resolved": 8,
        "pending": 2,
      },
      {
        "label": "New Customer",
        "color": Color(0xFF59C4FB),
        "total": 22,
        "resolved": 20,
        "pending": 2,
      },
    ];

    return Column(
      children: [
        Row(children: [
          Expanded(
              flex: 3,
              child: Text(
                'Call Type',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
              )),
          const SizedBox(width: 20),
          Expanded(
              flex: 1,
              child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Total',
                    style:
                        TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
                  ))),
          Expanded(
              flex: 1,
              child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Resolved',
                    style:
                        TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
                  ))),
          Expanded(
              flex: 1,
              child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Pending',
                    style:
                        TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
                  )))
        ]),
        SizedBox(
          height: 12,
        ),
        Column(
          children: callData.map((data) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  // Colored Dot
                  CircleAvatar(
                    radius: 5,
                    backgroundColor: data["color"],
                  ),
                  const SizedBox(width: 10),
                  // Label
                  Expanded(
                    flex: 3,
                    child: Text(
                      data["label"],
                      style:
                          const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ),
                  // Total
                  Expanded(
                    flex: 1,
                    child: Text(
                      data["total"].toString(),
                      style: TextStyle(
                          fontSize: 13,
                          color: data["color"],
                          fontWeight: FontWeight.w600), // Use label color
                      textAlign: TextAlign.center,
                    ),
                  ),
                  // Resolved
                  Expanded(
                    flex: 1,
                    child: Text(
                      data["resolved"].toString(),
                      style: TextStyle(
                          fontSize: 13,
                          color: data["color"],
                          fontWeight: FontWeight.w600), // Use label color
                      textAlign: TextAlign.center,
                    ),
                  ),
                  // Pending
                  Expanded(
                    flex: 1,
                    child: Text(
                      data["pending"].toString(),
                      style: TextStyle(
                          fontSize: 13,
                          color: data["color"],
                          fontWeight: FontWeight.w600), // Use label color
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
