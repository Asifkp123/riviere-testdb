import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Drivers/driverView_Active.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../Driver/Provider/Driver_provider.dart';
import '../../../../Branch Controller/branchProvider.dart';
import '../../../../Providers/branch_manager_provider.dart';

Widget DriverBuildInactiveGrid(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  return Consumer<BranchManagerProvider>(
    builder: (context32, bmPro, child) {
      return bmPro.isLoadingDrivers
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: CircularProgressIndicator(
                  color: blue4E9E,
                ),
              ),
            )
          : bmPro.filterInactiveDriversListForBm.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      'No Inactive Drivers',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
              : GridView.builder(
                  itemCount: bmPro.filterInactiveDriversListForBm.length,
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: 177,
                  ),
                  itemBuilder: (context, index) {
                    var item = bmPro.filterInactiveDriversListForBm[index];
                    return Consumer<DriverProvider>(
                      builder: (context12, driverPro, child) {
                        return InkWell(
                          onTap: () {
                            bmPro.setSelectedDriverDetails(item);
                            final firstRoute = item.staffRoute.isNotEmpty
                                ? item.staffRoute.first
                                : '';
                            final firstRouteId = item.staffRouteId.isNotEmpty
                                ? item.staffRouteId.first
                                : '';
                            provider.showDriverActiveDetailScreen(
                              item.staffRegionId,
                              firstRoute,
                              firstRouteId,
                              item.staffId,
                            );
                            if (firstRouteId.isNotEmpty) {
                              driverPro.fetchDriverStatus(firstRouteId);
                              driverPro.getDamageDataForSalesManager(firstRouteId);
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: CupertinoColors.inactiveGray.withOpacity(0.34),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 15),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 85,
                                        width: 85,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(20),
                                          image: DecorationImage(
                                            image: item.settingsimage != null
                                                ? item.settingsimage!
                                                : const AssetImage(
                                                        "assets/images/personimg.png")
                                                    as ImageProvider,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    item.staffName,
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w500,
                                                      color: Colors.black,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Row(
                                                  children: [
                                                    if (item.isSpareStaff) ...[
                                                      Container(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                                horizontal: 8,
                                                                vertical: 2),
                                                        decoration: BoxDecoration(
                                                          color: const Color(0xFF3F51B5),
                                                          borderRadius:
                                                              BorderRadius.circular(12),
                                                        ),
                                                        child: const Text(
                                                          "Spare",
                                                          style: TextStyle(
                                                            fontSize: 10,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 4),
                                                    ],
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                              horizontal: 8,
                                                              vertical: 2),
                                                      decoration: BoxDecoration(
                                                        color: Colors.red
                                                            .withOpacity(0.12),
                                                        borderRadius:
                                                            BorderRadius.circular(12),
                                                        border: Border.all(
                                                          color: Colors.red
                                                              .withOpacity(0.3),
                                                        ),
                                                      ),
                                                      child: const Text(
                                                        "Inactive",
                                                        style: TextStyle(
                                                          fontSize: 10,
                                                          fontWeight:
                                                               FontWeight.w600,
                                                          color: Colors.red,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: "EMP ID ",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 10,
                                                      color: Colors.grey[700],
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: item.staffEmployeeId,
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 12,
                                                      color: Colors.blue,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              item.staffPhoneNumber,
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              item.staffEmiratesId,
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 6),
                                        decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.only(
                                            topRight: Radius.circular(26),
                                            bottomRight: Radius.circular(26),
                                          ),
                                          color: Colors.grey[200],
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                              "In charge Route",
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.blueGrey,
                                              ),
                                            ),
                                            const SizedBox(width: 5),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 10, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  item.staffRoute.isNotEmpty
                                                      ? item.staffRoute.first
                                                      : 'None',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
    },
  );
}

Widget DriverBuildInactiveGridGM(BuildContext context) {
  return Consumer2<BranchManagerProvider, BranchProvider>(
    builder: (context32, bmPro, bm, child) {
      if (bmPro.isLoadingDrivers) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: CircularProgressIndicator(color: blue4E9E),
          ),
        );
      }

      if (bmPro.filterInactiveDriversListForBm.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Inactive Drivers',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }

      return Column(
        children: [
          GridView.builder(
            itemCount: bmPro.filterInactiveDriversListForBm.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: 177,
            ),
            itemBuilder: (context, index) {
              var item = bmPro.filterInactiveDriversListForBm[index];

              return Consumer<DriverProvider>(
                builder: (context12, driverPro, child) {
                  return InkWell(
                    onTap: () {
                      bmPro.setSelectedDriverDetails(item);
                      callNext(
                        DriverViewActive(
                          from: "GM",
                        ),
                        context,
                      );
                      final firstRouteId = item.staffRouteId.isNotEmpty
                          ? item.staffRouteId.first
                          : '';
                      if (firstRouteId.isNotEmpty) {
                        driverPro.fetchDriverStatus(firstRouteId);
                        driverPro.getDamageDataForSalesManager(firstRouteId);
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: CupertinoColors.inactiveGray.withOpacity(0.34),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 15),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 85,
                                  width: 85,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: DecorationImage(
                                      image: item.settingsimage != null
                                          ? item.settingsimage!
                                          : const AssetImage(
                                                  "assets/images/personimg.png")
                                              as ImageProvider,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              item.staffName,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              if (item.isSpareStaff) ...[
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                          horizontal: 8,
                                                          vertical: 2),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFF3F51B5),
                                                    borderRadius:
                                                        BorderRadius.circular(12),
                                                  ),
                                                  child: const Text(
                                                    "Spare",
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.w600,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                              ],
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: Colors.red
                                                      .withOpacity(0.12),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  border: Border.all(
                                                    color: Colors.red
                                                        .withOpacity(0.3),
                                                  ),
                                                ),
                                                child: const Text(
                                                  "Inactive",
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "EMP ID ",
                                              style: GoogleFonts.poppins(
                                                fontSize: 10,
                                                color: Colors.grey[700],
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.staffEmployeeId,
                                              style: GoogleFonts.poppins(
                                                fontSize: 12,
                                                color: Colors.blue,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        item.staffPhoneNumber,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        item.staffEmiratesId,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(26),
                                      bottomRight: Radius.circular(26),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      const Text(
                                        "In charge Route",
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.blueGrey,
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(18),
                                        ),
                                        child: Text(
                                          item.staffRoute.isNotEmpty
                                              ? item.staffRoute.first
                                              : 'None',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
          if (bmPro.hasMoreDrivers && bmPro.driverSearchQuery.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: bmPro.isLoadingMoreDrivers
                  ? const CircularProgressIndicator(color: blue4E9E)
                  : ElevatedButton(
                      onPressed: () {
                        bmPro.getDriversForGM(
                          statusType: "INACTIVE",
                          isLoadMore: true,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue4E9E,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'Load More Drivers',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
            ),
        ],
      );
    },
  );
}
