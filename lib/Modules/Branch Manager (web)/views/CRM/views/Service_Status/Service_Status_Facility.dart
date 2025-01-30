import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Service_Status/ServiceStatus_Facility_Completed.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Service_Status/ServiceStatus_Facility_PostPoned.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/Service_Status/ServiceStatus_Facility_Return.dart';
import '../../../../../../Constants/myColors.dart';
import 'ServiceStatus_Facility_All.dart';
import 'ServiceStatus_Facility_InProgress.dart';
import 'ServiceStatus_Facility_Pending.dart';
import 'ServiceStatus_Facility_Pickedup.dart';
import 'ServiceStatus_Facility_Serviced.dart';

class ServiceStatusFacility extends StatelessWidget {
  const ServiceStatusFacility({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: FacilityTabBar(),
      ),
    );
  }
}

class FacilityTabBar extends StatelessWidget {
  FacilityTabBar({super.key});

  final ValueNotifier<String> _selectedFilter =
      ValueNotifier<String>('All'); // Default filter

  // Sample count data
  final Map<String, int> _counts = {
    'All': 9,
    'Picked Up': 2,
    'Pending': 1,
    'In Progress': 1,
    'Postponed': 1,
    'Serviced': 1,
    'Returned': 1,
    'Completed': 1,
  };

  Widget _getTableForFilter(String filter, BuildContext context) {
    switch (filter) {
      case 'All':
        return Facility_All();
      case 'Picked Up':
        return Facility_PickUp();
      case 'Pending':
        return Facility_Pending();
      case 'In Progress':
        return Facility_InProgress();
      case 'Postponed':
        return Facility_PostPoned();
      case 'Serviced':
        return Facility_Serviced();
      case 'Returned':
        return Facility_Return();
      case 'Completed':
        return Facility_Completed();
      default:
        return Center(child: Text('Invalid Filter'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final filters = [
      'All',
      'Picked Up',
      'Pending',
      'In Progress',
      'Postponed',
      'Serviced',
      'Returned',
      'Completed',
    ];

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
                    final count =
                        _counts[filter] ?? 0; // Get count for the filter
                    return Container(
                      height: 45,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? blue8ED0 : whiteFFFF,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: whiteEBEB),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(
                                0, 4), // Changes position of shadow
                          ),
                        ],
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              filter,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                            Text("(${count})",
                                style: TextStyle(
                                  color:
                                      isSelected ? Colors.white : Colors.black,
                                ))
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          }).toList(),
        ),
        sizedBoxHT20,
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
