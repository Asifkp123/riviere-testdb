import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../controllers/admin_controllers.dart';
import '../../../controllers/dashboardScreenControllerForAdmin.dart';


class RegionTabAllEmployees extends StatelessWidget {
  RegionTabAllEmployees({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final staffDetails = Provider.of<AdminProvider>(context);

    // Initialize with 'All' if no region is selected
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (staffDetails.selectedRegion.isEmpty) {
        staffDetails.filterStaffList('All',context);
      }
    });


    // Calculate region-wise counts
    Map<String, int> regionCounts = {};
    for (var staff in staffDetails.addStaffDetailsList) {
      regionCounts[staff.staffRegion] = (regionCounts[staff.staffRegion] ?? 0) + 1;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRegionTab(
          context: context,
          regionName: 'All',
          count: staffDetails.addStaffDetailsList.length,
          isSelected: staffDetails.showAllStaff,
          staffDetails: staffDetails,
        ),

        // Dynamic regions from Firebase
        ...staffDetails.regionModelList.map((region) {
          return _buildRegionTab(
            context: context,
            regionName: region.regionName,
            count: staffDetails.addStaffDetailsList
                .where((staff) => staff.staffRegion == region.regionName)
                .length,
            isSelected: staffDetails.selectedRegion == region.regionName,
            staffDetails: staffDetails,
          );
        }).toList(),
      ],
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
    final calculatedCount = staffDetails.getCountForRegion(regionName, selectedJobRole);

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          staffDetails. clearRegionSelection();
          staffDetails.filterStaffList(regionName,context);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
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

