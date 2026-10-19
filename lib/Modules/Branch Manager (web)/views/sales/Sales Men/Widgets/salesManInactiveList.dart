import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Branch Controller/branchProvider.dart';
import '../../../../Branch Controller/dashboardScreenProviderforBM.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../Provider/branchManager_sales_provider.dart';

Widget SalesMenBuildInactiveGrid(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  final salesManProvider = Provider.of<SalesManProvider>(context, listen: false);

  return Consumer<BranchManagerSalesProvider>(
    builder: (context, value, child) {
      if (value.loaderBool) {
        return const Center(
          child: SizedBox(
            height: 40,
            width: 40,
            child: CircularProgressIndicator(color: Colors.blue),
          ),
        );
      }

      if (value.filterInactiveBranchWiseSalesManList.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Text(
              "No Inactive Salesmen",
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }

      return ListView.builder(
        itemCount: value.filterInactiveBranchWiseSalesManList.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          var salesman = value.filterInactiveBranchWiseSalesManList[index];
          return InkWell(
            onTap: () async {
              value.setSalesManDetails(salesman);
              salesManProvider.clearFilterDates();
              final now = DateTime.now();
              final firstDate = DateTime(now.year, now.month, now.day);
              final endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

              SharedPreferences prefs = await SharedPreferences.getInstance();
              String regionID = prefs.getString('regionId').toString();

              String routeId = salesman.routeIds.isNotEmpty ? salesman.routeIds.first : '';
              String routeNumber = salesman.routeNumber.isNotEmpty ? salesman.routeNumber.first : '';

              salesManProvider.fetchSaleBuildings(
                'pending',
                firstDate,
                endDate,
                routeId,
                routeNumber,
                regionID,
                salesman.section ?? '',
              );
              provider.showSalesmanActiveDetailScreen();
            },
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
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
                              image: DecorationImage(
                                image: salesman.salesManPhoto ??
                                    const AssetImage("assets/images/personimg.png")
                                        as ImageProvider,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        salesman.staffName,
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
                                        if (salesman.isSpareStaff) ...[
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF3F51B5),
                                              borderRadius: BorderRadius.circular(12),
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
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.red.withOpacity(0.12),
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(
                                              color: Colors.red.withOpacity(0.3),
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
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      TextSpan(
                                        text: salesman.empID,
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
                                  salesman.staffPhone,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  "EID ${salesman.emaratesID}",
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Center(
                                    child: Text(
                                      salesman.routeNumber.isNotEmpty
                                          ? salesman.routeNumber.join(', ')
                                          : "N/A",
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
            ),
          );
        },
      );
    },
  );
}

Widget SalesMenBuildInactiveGridgm(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  final salesManProvider = Provider.of<SalesManProvider>(context, listen: false);

  return Consumer<BranchManagerSalesProvider>(
    builder: (context, value, child) {
      if (value.loaderBool) {
        return const Center(
          child: SizedBox(
            height: 40,
            width: 40,
            child: CircularProgressIndicator(color: Colors.blue),
          ),
        );
      }

      if (value.filterInactiveBranchWiseSalesManList.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Text(
              "No Inactive Salesmen",
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }

      return Column(
        children: [
          ListView.builder(
            itemCount: value.filterInactiveBranchWiseSalesManList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              var salesman = value.filterInactiveBranchWiseSalesManList[index];

              return InkWell(
                onTap: () async {
                  value.setSalesManDetails(salesman);
                  salesManProvider.clearFilterDates();

                  final now = DateTime.now();
                  final firstDate = DateTime(now.year, now.month, now.day);
                  final endDate = firstDate.add(
                    const Duration(hours: 23, minutes: 59, seconds: 59),
                  );

                  String routeId = salesman.routeIds.isNotEmpty ? salesman.routeIds.first : '';
                  String routeNumber = salesman.routeNumber.isNotEmpty ? salesman.routeNumber.first : '';

                  salesManProvider.fetchSaleBuildings(
                    'pending',
                    firstDate,
                    endDate,
                    routeId,
                    routeNumber,
                    salesman.regionId,
                    salesman.section ?? '',
                  );
                  provider.showSalesmanActiveDetailScreen();
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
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
                                  image: DecorationImage(
                                    image: salesman.salesManPhoto ??
                                        const AssetImage(
                                          "assets/images/personimg.png",
                                        ) as ImageProvider,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            salesman.staffName,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            if (salesman.isSpareStaff) ...[
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 8, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFF3F51B5),
                                                  borderRadius: BorderRadius.circular(12),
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
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 8, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.red.withOpacity(0.12),
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: Colors.red.withOpacity(0.3),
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
                                            text: salesman.empID,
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
                                      salesman.staffPhone,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      "EID ${salesman.emaratesID}",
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
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Center(
                                        child: Text(
                                          salesman.routeNumber.isNotEmpty
                                              ? salesman.routeNumber.join(', ')
                                              : "N/A",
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
                ),
              );
            },
          ),
          if (value.hasMoreSalesmen && value.salesManSearchQuery.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: value.isLoadingMoreSalesmen
                  ? const CircularProgressIndicator(color: Colors.blue)
                  : ElevatedButton(
                      onPressed: () {
                        value.fetchBranchWiseSalesManGM(
                          'INACTIVE',
                          isLoadMore: true,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'Load More Salesmen',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
            ),
        ],
      );
    },
  );
}
