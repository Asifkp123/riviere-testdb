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

Widget DriverVacationGrid(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<BranchManagerProvider>(
      builder: (context32,bmPro,child) {
      return bmPro.isLoadingDrivers?
      const Center(
        child:  Padding(
          padding: EdgeInsets.all(12),
          child: CircularProgressIndicator(
            color: blue4E9E,
          ),
        ),
      ):
      bmPro.filterVacationDriversListForBm.isEmpty?
      Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            'No Data Found',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ):GridView.builder(
        shrinkWrap: true,
        itemCount: bmPro.filterVacationDriversListForBm.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          mainAxisExtent: 150,
        ),
        itemBuilder: (context, index) {
          var item =bmPro.filterVacationDriversListForBm[index];
          return Consumer<DriverProvider>(
              builder: (context12,driverPro,child) {
              return InkWell(
                onTap: () {
                  bmPro.setSelectedDriverDetails(item);
                  // provider.showDriverVacationDetailScreen();
                  final firstRoute = item.staffRoute.isNotEmpty ? item.staffRoute.first : '';
                  final firstRouteId = item.staffRouteId.isNotEmpty ? item.staffRouteId.first : '';
                  provider.showDriverActiveDetailScreen(item.staffRegionId, firstRoute, firstRouteId, item.staffId);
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
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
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
                                image: const DecorationImage(
                                  image: AssetImage("assets/images/personimg.png"),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        item.staffName,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/images/edits.png",
                                          scale: 4,
                                        ),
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
                                  Row(
                                    children: [
                                      RichText(
                                        text:  TextSpan(
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                          ),
                                          children: [
                                            const TextSpan(
                                              text: "Start : ",
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.vacationFrom,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black,
                                              ),
                                            ),
                                            const TextSpan(
                                              text: " End : ",
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.vacationTo,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black,
                                              ),
                                            ),
                                            if (item.vacationFrom != null &&
                                                item.vacationTo != null &&
                                                item.vacationFrom!.isNotEmpty &&
                                                item.vacationTo!.isNotEmpty)
                                              TextSpan(
                                                text: () {
                                                  try {
                                                     DateTime? parseRobust(String dateStr) {
                                                       final cleanStr = dateStr.trim();
                                                       if (cleanStr.isEmpty) return null;
                                                       try {
                                                         final parsed = DateTime.tryParse(cleanStr);
                                                         if (parsed != null) return DateTime(parsed.year, parsed.month, parsed.day);
                                                         
                                                         final datePart = cleanStr.split(' ')[0];
                                                         final separators = ['-', '/'];
                                                         for (var sep in separators) {
                                                           if (datePart.contains(sep)) {
                                                             final parts = datePart.split(sep);
                                                             if (parts.length == 3) {
                                                               final year = int.tryParse(parts[0].length == 4 ? parts[0] : parts[2]);
                                                               final month = int.tryParse(parts[1]);
                                                               final day = int.tryParse(parts[0].length == 4 ? parts[2] : parts[0]);
                                                               if (year != null && month != null && day != null) {
                                                                 return DateTime(year, month, day);
                                                               }
                                                             }
                                                           }
                                                         }
                                                       } catch (_) {}
                                                       return null;
                                                     }
                                                    final fromDate = parseRobust(item.vacationFrom!);
                                                    final toDate = parseRobust(item.vacationTo!);
                                                    if (fromDate != null && toDate != null) {
                                                      final days = toDate.difference(fromDate).inDays + 1;
                                                      return "  Days: $days";
                                                    }
                                                  } catch (_) {}
                                                  return "";
                                                }(),
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.redAccent,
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
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          );
        },
      );
    }
  );
}

Widget DriverBuildVacationGridGM(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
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
      if (bmPro.filterVacationDriversListForBm.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              bmPro.driverSearchQuery.isNotEmpty
                  ? "No Vacation Drivers match '${bmPro.driverSearchQuery}'"
                  : "No Vacation Drivers available",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
        );
      }
      return Column(
        children: [
          GridView.builder(
            itemCount: bmPro.filterVacationDriversListForBm.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: 150,
            ),
            itemBuilder: (context, index) {
              var item = bmPro.filterVacationDriversListForBm[index];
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            item.staffName,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {},
                                            child: Image.asset(
                                              "assets/images/edits.png",
                                              scale: 4,
                                            ),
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
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.grey,
                                              ),
                                              children: [
                                                const TextSpan(
                                                  text: "Start : ",
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: item.vacationFrom,
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                const TextSpan(
                                                  text: " End : ",
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: item.vacationTo,
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                if (item.vacationFrom != null &&
                                                    item.vacationTo != null &&
                                                    item.vacationFrom!.isNotEmpty &&
                                                    item.vacationTo!.isNotEmpty)
                                                  TextSpan(
                                                    text: () {
                                                      try {
                                                        DateTime? parseRobust(
                                                            String dateStr) {
                                                          final cleanStr =
                                                              dateStr.trim();
                                                          if (cleanStr.isEmpty)
                                                            return null;
                                                          try {
                                                            final parsed =
                                                                DateTime.tryParse(
                                                                    cleanStr);
                                                            if (parsed != null)
                                                              return DateTime(
                                                                  parsed.year,
                                                                  parsed.month,
                                                                  parsed.day);

                                                            final datePart =
                                                                cleanStr
                                                                    .split(' ')[0];
                                                            final separators = [
                                                              '-',
                                                              '/'
                                                            ];
                                                            for (var sep
                                                                in separators) {
                                                              if (datePart
                                                                  .contains(sep)) {
                                                                final parts =
                                                                    datePart
                                                                        .split(
                                                                            sep);
                                                                if (parts.length ==
                                                                    3) {
                                                                  final year =
                                                                      int.tryParse(parts[0].length == 4
                                                                          ? parts[0]
                                                                          : parts[2]);
                                                                  final month =
                                                                      int.tryParse(
                                                                          parts[1]);
                                                                  final day =
                                                                      int.tryParse(parts[0].length == 4
                                                                          ? parts[2]
                                                                          : parts[0]);
                                                                  if (year !=
                                                                          null &&
                                                                      month !=
                                                                          null &&
                                                                      day !=
                                                                          null) {
                                                                    return DateTime(
                                                                        year,
                                                                        month,
                                                                        day);
                                                                  }
                                                                }
                                                              }
                                                            }
                                                          } catch (_) {}
                                                          return null;
                                                        }

                                                        final fromDate =
                                                            parseRobust(
                                                                item.vacationFrom!);
                                                        final toDate =
                                                            parseRobust(
                                                                item.vacationTo!);
                                                        if (fromDate != null &&
                                                            toDate != null) {
                                                          final days = toDate
                                                                  .difference(
                                                                      fromDate)
                                                                  .inDays +
                                                              1;
                                                          return "  Days: $days";
                                                        }
                                                      } catch (_) {}
                                                      return "";
                                                    }(),
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.redAccent,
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
                          statusType: "On Vacation",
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
