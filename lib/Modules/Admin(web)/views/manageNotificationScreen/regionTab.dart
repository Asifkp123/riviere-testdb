import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../controllers/admin_controllers.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';



class RegionTabAllEmployeesForNotifcation extends StatelessWidget {
  RegionTabAllEmployeesForNotifcation({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final staffDetails = Provider.of<AdminProvider>(context);

    // Initialize with 'All' if no region is selected
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (staffDetails.selectedNotificationRegion.isEmpty) {
        staffDetails.filterForNotification('All',context);
      }
    });


    // Calculate region-wise counts
    Map<String, int> regionCounts = {};
    for (var staff in staffDetails.notificationList) {
      regionCounts[staff.notificationRegionName.toString()] = (regionCounts[staff.notificationRegionName] ?? 0) + 1;
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRegionTab(
            context: context,
            regionName: 'All',
            count: staffDetails.notificationList.length,
            isSelected: staffDetails.showAllNotification,
            staffDetails: staffDetails,
          ),
      
          // Dynamic regions from Firebase
          ...staffDetails.regionModelList.map((region) {
            return _buildRegionTab(
              context: context,
              regionName: region.regionName,
              count: staffDetails.notificationList
                  .where((staff) => staff.notificationRegionName.any(
                      (r) => r.trim().toLowerCase() ==
                          (region.regionName ?? '').trim().toLowerCase()))
                  .length,
              isSelected: region.regionName == 'All'
                  ? staffDetails.showAllNotification
                  : staffDetails.selectedNotificationRegion == region.regionName,
              staffDetails: staffDetails,
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildRegionTab({
    required BuildContext context,
    required String regionName,
    required int count,
    required bool isSelected,
    required AdminProvider staffDetails,
  }) {
    final dashProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final selectedJobRole = dashProvider.selectedEmployee;
    final calculatedCount = staffDetails.getCountForRegionForNotificationRegion(regionName, selectedJobRole);
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: GestureDetector(
        onTap: () {
          staffDetails. clearRegionSelectionNotification();
          staffDetails.filterForNotification(regionName,context);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected ? blue3F9D : Colors.grey,
              width: 1,
            ),
            color: isSelected ? blue3F9D : Colors.white,
          ),
          child: Center(
            child: Row(
              children: [
                Text(
                  regionName,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
                if (isSelected)
                  Container(
                    margin: EdgeInsets.only(left: 10),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                    child: Center(
                      child: Text(
                        calculatedCount.toString(),
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

