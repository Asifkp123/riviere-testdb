
import 'package:flutter/material.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/ServiceStatus_Sale_Completed.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/ServiceStatus_Sale_Pickedup.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/ServiceStatus_Sale_Postponed.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/ServiceStatus_Sale_Serviced.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/ServiceStatus_Sales_All.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import 'ServiceStatus_Facility_All.dart';
import 'ServiceStatus_Facility_Completed.dart';
import 'ServiceStatus_Facility_InProgress.dart';
import 'ServiceStatus_Facility_Pending.dart';
import 'ServiceStatus_Facility_Pickedup.dart';
import 'ServiceStatus_Facility_PostPoned.dart';
import 'ServiceStatus_Facility_Return.dart';
import 'ServiceStatus_Facility_Serviced.dart';
import 'ServiceStatus_Sale_InProgress.dart';
import 'ServiceStatus_Sale_Pending.dart';
import 'ServiceStatus_Sale_Returned.dart';

class ServiceStatusSaleGM extends StatelessWidget {
  const ServiceStatusSaleGM({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: FacilityTabBarGM(),

    );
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
                            offset: const Offset(0, 4), // Changes position of shadow
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          filter,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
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

