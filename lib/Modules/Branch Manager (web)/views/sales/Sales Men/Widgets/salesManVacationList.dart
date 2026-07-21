import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget SalesMenbuildVacationGrid(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  final salesManProvider = Provider.of<SalesManProvider>(context, listen: false);
  
  int getDaysCount(String from, String to) {
    try {
      DateTime? parseRobust(String dateStr) {
        if (dateStr.isEmpty) return null;
        final parsed = DateTime.tryParse(dateStr);
        if (parsed != null) return DateTime(parsed.year, parsed.month, parsed.day);
        
        final separators = ['-', '/'];
        for (var sep in separators) {
          if (dateStr.contains(sep)) {
            final parts = dateStr.split(sep);
            if (parts.length == 3) {
              if (parts[0].length == 4) {
                return DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
              } else if (parts[2].length == 4) {
                return DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
              }
            }
          }
        }
        return null;
      }
      final fromDate = parseRobust(from);
      final toDate = parseRobust(to);
      if (fromDate != null && toDate != null) {
        return toDate.difference(fromDate).inDays + 1;
      }
    } catch (_) {}
    return 0;
  }

  return Consumer<BranchManagerSalesProvider>(
    builder: (context, value, child) {
      return value.loaderBool
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                ListView.builder(
                  itemCount: value.filterVacationBranchWiseSalesManList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var salesman = value.filterVacationBranchWiseSalesManList[index];
                    final days = getDaysCount(salesman.vacationFrom, salesman.vacationTo);

                    return InkWell(
                      onTap: () async {
                        value.setSalesManDetails(salesman);
                        salesManProvider.clearFilterDates();
                        final now = DateTime.now();
                        final firstDate = DateTime(now.year, now.month, now.day);
                        final endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                        SharedPreferences prefs = await SharedPreferences.getInstance();
                        String regionID = prefs.getString('regionId').toString();

                        salesManProvider.fetchSaleBuildings(
                          'pending',
                          firstDate,
                          endDate,
                          value.salesmanDetails.routeIds.first,
                          value.salesmanDetails.routeNumber.first,
                          regionID,
                          value.salesmanDetails.section ?? '',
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
                                              const AssetImage("assets/images/personimg.png") as ImageProvider,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            salesman.staffName,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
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
                                    RichText(
                                      text: TextSpan(
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                        ),
                                        children: [
                                          const TextSpan(
                                            text: "Start: ",
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          TextSpan(
                                            text: salesman.vacationFrom,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ),
                                          const TextSpan(
                                            text: "  End: ",
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          TextSpan(
                                            text: salesman.vacationTo,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ),
                                          if (days > 0)
                                            TextSpan(
                                              text: "  Days: $days",
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.redAccent,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 2.8,
                                        ),
                                        const SizedBox(width: 5),
                                        Image.asset(
                                          'assets/callButton.png',
                                          scale: 2.8,
                                        ),
                                      ],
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
                                'VACATION',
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
