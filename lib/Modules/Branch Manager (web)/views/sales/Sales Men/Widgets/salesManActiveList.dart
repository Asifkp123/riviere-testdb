import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../Provider/branchManager_sales_provider.dart';

Widget SalesMenBuildActiveGrid(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  SalesManProvider salesManProvider=Provider.of<SalesManProvider>(context,listen: false);

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<BranchManagerSalesProvider>(
    builder: (context,value,child) {
      return
        value.loaderBool?
      Center(
        child: SizedBox(
            height: 40,
            width: 40,
            child: CircularProgressIndicator(color: Colors.blue,)),
      ):
        ListView.builder(
        itemCount: value.filterBranchWiseSalesManList.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          var salesman = value.filterBranchWiseSalesManList[index];
          return InkWell(
            onTap: () async {
              print(' FRJFRKFRF ');
              final managerProvider =
              Provider.of<SalesManagerMainProvider>(context, listen: false);
              value.setSalesManDetails(salesman);

              final now = DateTime.now();
              final firstDate = DateTime(now.year, now.month, now.day);
              final endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));


              SharedPreferences prefs = await SharedPreferences.getInstance();
              String regionID = prefs.getString('regionId').toString();

              final today = DateFormat('EEEE').format(now);
              // managerProvider.getBuildingsAndFloorsByRoute(value.salesmanDetails.routeNumber.first,today);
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
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    salesman.staffName,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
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
                            color: Colors.lightBlue[100],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "In charge Route",
                                style: const TextStyle(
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
                                child:  Center(
                                  child: Text(
                                    "${salesman.routeNumber.join(', ')}",
                                    style: TextStyle(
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
    }
  );
}
