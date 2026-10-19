import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/sales%20ExecutiveView_Active.dart';

import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Branch Controller/branchProvider.dart';

Widget salesExecutiveBuildActiveGrid(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);

  return Consumer<BranchManagerSalesProvider>(
    builder: (context,value,child) {
      return
        value.excecutiveLoader?
        Center(child: CircularProgressIndicator()):
        GridView.builder(
          itemCount: value.filterBranchWiseExcecutivesList.length,
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            mainAxisExtent: 177,
          ),
          itemBuilder: (context, index) {
            var items = value.filterBranchWiseExcecutivesList[index];
            return InkWell(
              onTap: (){
                print(' THIiiiiii');
                DateTime day = DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                salesExecutiveProvider.fetchEnquiries(items.id,"SAVED",items.regionID,items.routeNo,firstDate,endDate);
                provider.showSalesExecutiveActiveDetailScreen();
                value.setBMSelectedExcecutiveData(items);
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
                        image: items.salesManPhoto != null
                            ? items.salesManPhoto! // ✅ MemoryImage from base64
                            : const AssetImage("assets/images/personimg.png")
                        as ImageProvider, // ✅ fallback asset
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
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        items.name,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (items.isSpareStaff) ...[
                                      const SizedBox(width: 8),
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
                                    ],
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
                                        text: "${items.empID}",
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
                                  "${items.phoneNumber}",
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  "EID ${items.emiratesID}",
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
                                      "${items.routeNo}",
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
          }
          // return Container(
          //   height: height,
          //   child: GridView.builder(
          //     itemCount: 8,
          //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          //       crossAxisCount: 2,
          //       crossAxisSpacing: 10,
          //       mainAxisSpacing: 10,
          //       mainAxisExtent: 177,
          //     ),
          //     itemBuilder: (context, index) {
          //       return InkWell(
          //         onTap: () => provider
          //             .showSalesExecutiveActiveDetailScreen(), //callNext(SalesExecutiveviewActive(), context),
          //         child: Container(
          //           decoration: BoxDecoration(
          //             color: Colors.white,
          //             borderRadius: BorderRadius.circular(10),
          //             border: Border.all(
          //               color: CupertinoColors.inactiveGray.withOpacity(0.34),
          //             ),
          //           ),
          //           child: Padding(
          //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          //             child: Column(
          //               children: [
          //                 Row(
          //                   mainAxisAlignment: MainAxisAlignment.start,
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   children: [
          //                     Container(
          //                       height: 85,
          //                       width: width / 15.8,
          //                       decoration: BoxDecoration(
          //                         borderRadius: BorderRadius.circular(20),
          //                         image: const DecorationImage(
          //                           image: AssetImage("assets/images/personimg.png"),
          //                           fit: BoxFit.fill,
          //                         ),
          //                       ),
          //                     ),
          //                     const SizedBox(width: 5),
          //                     Expanded(
          //                       child: Column(
          //                         crossAxisAlignment: CrossAxisAlignment.start,
          //                         children: [
          //                           Row(
          //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                             children: [
          //                               Text(
          //                                 "Rehman Ali",
          //                                 style: const TextStyle(
          //                                   fontSize: 14,
          //                                   fontWeight: FontWeight.w500,
          //                                   color: Colors.black,
          //                                 ),
          //                               ),
          //                               InkWell(
          //                                 onTap: () {},
          //                                 child: Image.asset(
          //                                   "assets/images/edits.png",
          //                                   scale: 4,
          //                                 ),
          //                               ),
          //                             ],
          //                           ),
          //                           RichText(
          //                             text: TextSpan(
          //                               children: [
          //                                 TextSpan(
          //                                   text: "EMP ID ",
          //                                   style: GoogleFonts.poppins(
          //                                     fontSize: 10,
          //                                     color: Colors.grey[700],
          //                                     fontWeight: FontWeight.w400,
          //                                   ),
          //                                 ),
          //                                 TextSpan(
          //                                   text: "1030",
          //                                   style: GoogleFonts.poppins(
          //                                     fontSize: 12,
          //                                     color: Colors.blue,
          //                                     fontWeight: FontWeight.w600,
          //                                   ),
          //                                 ),
          //                               ],
          //                             ),
          //                           ),
          //                           const SizedBox(height: 3),
          //                           Text(
          //                             "055 7483347",
          //                             style: const TextStyle(
          //                               fontSize: 10,
          //                               fontWeight: FontWeight.w400,
          //                               color: Colors.grey,
          //                             ),
          //                           ),
          //                           const SizedBox(height: 3),
          //                           Text(
          //                             "EID 784 9876 1234567 1",
          //                             style: const TextStyle(
          //                               fontSize: 10,
          //                               fontWeight: FontWeight.w400,
          //                               color: Colors.grey,
          //                             ),
          //                           ),
          //                         ],
          //                       ),
          //                     ),
          //                   ],
          //                 ),
          //                 const SizedBox(height: 10),
          //                 Row(
          //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                   children: [
          //                     Container(
          //                       padding: const EdgeInsets.symmetric(
          //                           horizontal: 15, vertical: 6),
          //                       decoration: BoxDecoration(
          //                         borderRadius: const BorderRadius.only(
          //                           topRight: Radius.circular(26),
          //                           bottomRight: Radius.circular(26),
          //                         ),
          //                         color: Colors.lightBlue[100],
          //                       ),
          //                       child: Row(
          //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                         children: [
          //                           Text(
          //                             "In charge Route",
          //                             style: const TextStyle(
          //                               fontSize: 10,
          //                               fontWeight: FontWeight.w400,
          //                               color: Colors.blueGrey,
          //                             ),
          //                           ),
          //                           const SizedBox(width: 5),
          //                           Container(
          //                             padding: const EdgeInsets.symmetric(
          //                                 horizontal: 10, vertical: 4),
          //                             decoration: BoxDecoration(
          //                               color: Colors.white,
          //                               borderRadius: BorderRadius.circular(18),
          //                             ),
          //                             child: const Center(
          //                               child: Text(
          //                                 "E109",
          //                                 style: TextStyle(
          //                                   fontSize: 12,
          //                                   fontWeight: FontWeight.w400,
          //                                   color: Colors.black,
          //                                 ),
          //                               ),
          //                             ),
          //                           ),
          //                         ],
          //                       ),
          //                     ),
          //                     Expanded(
          //                       child: Row(
          //                         children: [
          //                           const Spacer(),
          //                           Image.asset(
          //                             'assets/whatsAppButton.png',
          //                             scale: 2.8,
          //                           ),
          //                           const SizedBox(width: 5),
          //                           Image.asset(
          //                             'assets/callButton.png',
          //                             scale: 2.8,
          //                           ),
          //                         ],
          //                       ),
          //                     ),
          //                   ],
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ),
          //       );
          //     },
          //   ),
          // );
          );
    }
  );
}
Widget salesExecutiveBuildActiveGridGM(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  SalesExecutiveProvider salesExecutiveProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);

  return Consumer<BranchManagerSalesProvider>(
    builder: (context, value, child) {
      return value.excecutiveLoader
          ? Center(child: CircularProgressIndicator())
          : Column(
        children: [
          GridView.builder(
            itemCount: value.filterBranchWiseExcecutivesList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: 177,
            ),
            itemBuilder: (context, index) {
              var items = value.filterBranchWiseExcecutivesList[index];
              return InkWell(
                onTap: () {
                  print(' THIiiiiii');
                  DateTime day = DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  salesExecutiveProvider.fetchEnquiries(items.id, "SAVED", items.regionID, items.routeNo, firstDate, endDate);
                  // provider.showSalesExecutiveActiveDetailScreen();
                  callNext(SalesExecutiveviewActive(from: "GM",regionId: items.regionID,routeId: items.routeList.first,staffId: items.userId,jobrole: items.jobRole,), context);
                  value.setBMSelectedExcecutiveData(items);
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
                                  image: items.salesManPhoto != null
                                      ? items.salesManPhoto!
                                      : const AssetImage("assets/images/personimg.png") as ImageProvider,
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          items.name,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (items.isSpareStaff) ...[
                                        const SizedBox(width: 8),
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
                                      ],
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
                                          text: "${items.empID}",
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
                                    "${items.phoneNumber}",
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    "EID ${items.emiratesID}",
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
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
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
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "${items.routeNo}",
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
          ),
          if (value.hasMoreExecutives && value.searchQueryNew.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 2),
              child: value.isLoadingMoreExecutives
                  ? const Center(
                child: CircularProgressIndicator(color: Colors.blue),
              )
                  : ElevatedButton(
                onPressed: () {
                  final branchController =
                  Provider.of<BranchManagerSalesProvider>(context, listen: false);
                  final BM =
                  Provider.of<BranchProvider>(context, listen: false);

                  String status = BM.selectedSalesIndex == 0
                      ? 'ACTIVE'
                      : (BM.selectedSalesIndex == 1 ? 'VACATION' : 'INACTIVE');

                  value.getRegionWiseExcecutivesGM(
                    status,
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
                  'Load More Executives',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

        ],
      );
    },
  );
}
