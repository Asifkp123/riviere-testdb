

import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import 'ServiceStatus_Facility_All.dart';
import 'ServiceStatus_Facility_Completed.dart';
import 'ServiceStatus_Facility_InProgress.dart';
import 'ServiceStatus_Facility_Pending.dart';
import 'ServiceStatus_Facility_Pickedup.dart';
import 'ServiceStatus_Facility_PostPoned.dart';
import 'ServiceStatus_Facility_Return.dart';
import 'ServiceStatus_Facility_Serviced.dart';

class ServiceStatusFacilityGM extends StatelessWidget {
  const ServiceStatusFacilityGM({super.key});

  @override
  Widget build(BuildContext context) {
    return FacilityTabBarGM();
  }
}

class FacilityTabBarGM extends StatelessWidget {
  FacilityTabBarGM({super.key});

  final ValueNotifier<String> _selectedFilter = ValueNotifier<String>('All'); // Default filter

  // List of filters
  final List<String> filters = [
    'All',
    'Picked Up',
    'Pending',
    'In Progress',
    'Postponed',
    'Serviced',
    'Returned',
    'Completed',
  ];

  Widget _getTableForFilter(String filter, BuildContext context) {
    switch (filter) {
      case 'All':
        return Facility_AllGM();
      case 'Picked Up':
        return Facility_PickUpGM();
      case 'Pending':
        return Facility_PendingGM();
      case 'In Progress':
        return Facility_InProgressGM();
      case 'Postponed':
        return Facility_PostPonedGM();
      case 'Serviced':
        return Facility_ServicedGM();
      case 'Returned':
        return Facility_ReturnGM();
      case 'Completed':
        return Facility_CompletedGM();
      default:
        return Center(child: Text('Invalid Filter'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: filters.map((filter) {
            return Expanded(
              child: InkWell(
                onTap: () {
                  _selectedFilter.value = filter;
                },
                child: ValueListenableBuilder<String>(
                  valueListenable: _selectedFilter,
                  builder: (context, selectedFilter, child) {
                    final isSelected = selectedFilter == filter;
                    return Container(
                      height: 45,
                      margin: const EdgeInsets.symmetric(horizontal: 7),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? blue8ED0 : whiteFFFF,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.06), // RGBA(0, 0, 0, 0.06)
                            offset: Offset(0, 2), // Horizontal and vertical offsets (x: 0, y: 2)
                            blurRadius: 2.0, // Blur radius
                            spreadRadius: 0.0, // Spread radius
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text_Widget(text:
                          filter,
                         color: isSelected? whiteFFFF:black0000,
                         fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 32),
        Expanded(
          child: ValueListenableBuilder<String>(
            valueListenable: _selectedFilter,
            builder: (context, selectedFilter, child) {
              return _getTableForFilter(selectedFilter, context);
            },
          ),
        ),
      ],
    );
  }
}




