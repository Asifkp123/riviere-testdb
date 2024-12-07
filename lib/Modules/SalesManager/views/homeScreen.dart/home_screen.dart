import 'dart:math';

import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';

class SalesManagerHomeScreen extends StatelessWidget {
  const SalesManagerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0,
                      blurRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: HorizontalCalendar(),
              ),
              SizedBox(height: 16,),

              // Consumer<MainProvider>(
              //   builder: (context, provider, child) {
              //     return CircularPercentIndicator(
              //       radius: 100,
              //       lineWidth: 30,
              //       animation: true,
              //       arcType: ArcType.HALF,
              //       percent: provider.currentPercent, // Bind percentage here
              //       arcBackgroundColor: Colors.grey.withOpacity(0.3),
              //       startAngle: 270,
              //       circularStrokeCap: CircularStrokeCap.square,
              //       progressColor: Theme.of(context).primaryColor,
              //     );
              //   },
              // ),

              Consumer<MainProvider>(
                builder: (context,mainPro,_) {
                  return Container(
                    width: 350,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      image: DecorationImage(image: AssetImage("assets/images/sales_percentage_bg.png"),fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(16),
                      
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Today's\nDeliveries",
                              style: TextStyle(
                                color: whiteFFFF,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "16/11/2024",
                                  style: TextStyle(
                                    color: whiteFFFF,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  "Tuesday",
                                  style: TextStyle(
                                    color: whiteFFFF,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        // Gauge
                        SizedBox(
                          width: 150,
                          height: 80,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                size: const Size(250, 150),
                                painter: GaugePainter(30), // 18% progress
                              ),
                              // Text(
                              //   "18%", // Dynamic percentage text
                              //   style: const TextStyle(
                              //     color: Colors.white,
                              //     fontSize: 32,
                              //     fontWeight: FontWeight.bold,
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        // Statistics
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatsColumn(
                              context,
                              label: "Total",
                              count: mainPro.totalDeliveries,
                              weight: mainPro.totalWeight,
                            ),
                            _buildStatsColumn(
                              context,
                              label: "Completed",
                              count: mainPro.completedDeliveries,
                              weight: mainPro.completedWeight,
                            ),
                            _buildStatsColumn(
                              context,
                              label: "Pending",
                              count: mainPro.pendingDeliveries,
                              weight: mainPro.pendingWeight,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }
              ),

              SizedBox(height: 40),
              // Buttons to update the percentage

          
              Text('Home Screen'),
            ],
          
          ),
        ),
      ),);
  }
}

Widget _buildStatsColumn(
    BuildContext context, {
      required String label,
      required int count,
      required int weight,
    }) {
  return Column(
    children: [
      Text(
        label,
        style: TextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      SizedBox(height: 8),
      Text(
        "$count",
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 4),
      Text(
        "$weight",
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 14,
        ),
      ),
    ],
  );
}
