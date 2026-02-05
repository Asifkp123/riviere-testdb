import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/abuDhabi_details_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../Controllers/head_cashier_controllers.dart';

class CorporateCustomersScreen extends StatelessWidget {
  CorporateCustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainPro = Provider.of<HeadCashierMainProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Container(
          height: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Corporate Customers',
                    fontSize: 16,
                    fontweight: wt500,
                  ),
                  InkWell(
                    onTap: () {
                      mainPro.poController.clear();
                      provider.showCorporateRequests();
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                      mainPro.fetchCorporateCustomersDateWiseRequests(firstDate, endDate);
                    },
                    child: Container(
                      padding:

                          EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                          border: Border.all(color: blue3F9D, width: 1),
                          borderRadius: BorderRadius.circular(30)),
                      child: Row(
                        children: [
                          Image.asset(
                              'assets/finantialManager/corporaterequests.png',
                              scale: 4),
                          sizedBoxWT10,
                          Text_Widget(
                            text: 'Corporate Requests',
                            fontSize: 14,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),

                  Expanded(child: corporateCutomerList(context)),



              Consumer<HeadCashierMainProvider>(
                builder: (context, va, _) {
                  /// ❌ No pagination if no data
                  if (va.corporateDocCount <= 0) {
                    return const SizedBox();
                  }

                  /// 📄 Total pages
                  int totalPages =
                  (va.corporateDocCount / va.corporatePageSize).ceil();
                  if (totalPages < 1) totalPages = 1;

                  /// 🔢 Page range (1–10 style)
                  int startPage =
                  (va.corporateCurrentPageIndex + 1 - 4).clamp(1, totalPages);
                  int endPage =
                  (startPage + 9).clamp(startPage, totalPages);

                  return Container(
                    width: width,
                    height: height / 17,
                    padding: EdgeInsets.only(left: width / 185),
                    decoration: BoxDecoration(
                      color: clFFFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          offset: const Offset(0, -4),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: width / 10),

                        /// ⬅ BACK + PAGE NUMBERS + ➡ NEXT
                        Row(
                          children: [
                            /// ⬅ PREVIOUS
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                    va.corporateCurrentPageIndex <= 0
                                    ? null
                                    : () => va.fetchCorporateCustomerHeadAtPage(
                                  va.corporateCurrentPageIndex - 1,
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            /// 🔄 LOADER OR PAGE NUMBERS
                            if (va.isCorporateLoading)
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: SizedBox(
                                  width: 25,
                                  height: 25,
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            else
                              Row(
                                children: [
                                  for (int i = startPage; i <= endPage; i++)
                                    InkWell(
                                      onTap: () {
                                        if (va.corporateCurrentPageIndex + 1 != i) {
                                          va.fetchCorporateCustomerHeadAtPage(i - 1);
                                        }
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: width / 350),
                                        padding: EdgeInsets.all(width / 220),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            strokeAlign: 0.5,
                                            color: va.corporateCurrentPageIndex + 1 == i
                                                ? grey9B9B
                                                : Colors.transparent,
                                            width: 0.5,
                                          ),
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                        child: Text(
                                          '$i',
                                          style: TextStyle(
                                            color: va.corporateCurrentPageIndex + 1 == i
                                                ? cl000000
                                                : grey9B9B,
                                            fontSize: width / 125,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),

                            const SizedBox(width: 10),

                            /// ➡ NEXT
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                    (va.corporateCurrentPageIndex + 1) >=
                                        totalPages
                                    ? null
                                    : () => va.fetchCorporateCustomerHeadAtPage(
                                  va.corporateCurrentPageIndex + 1,
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: width / 10),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        );
      }),
    );
  }

}



class CorporateCustomersScreenBm extends StatelessWidget {
  final String regionId;
  CorporateCustomersScreenBm({super.key, required this.regionId});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainPro = Provider.of<HeadCashierMainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Container(
          height: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Corporate Customers',
                    fontSize: 16,
                    fontweight: wt500,
                  ),
                  // InkWell(
                  //   onTap: () {
                  //     provider.showCorporateRequests();
                  //     DateTime day = DateTime.now();
                  //     DateTime firstDate = DateTime(day.year, day.month, day.day);
                  //     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  //
                  //     mainPro.fetchCorporateCustomersDateWiseRequests(firstDate, endDate);
                  //   },
                  //   child: Container(
                  //     padding:
                  //
                  //         EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  //     decoration: BoxDecoration(
                  //         border: Border.all(color: blue3F9D, width: 1),
                  //         borderRadius: BorderRadius.circular(30)),
                  //     child: Row(
                  //       children: [
                  //         Image.asset(
                  //             'assets/finantialManager/corporaterequests.png',
                  //             scale: 4),
                  //         sizedBoxWT10,
                  //         Text_Widget(
                  //           text: 'Corporate Requests',
                  //           fontSize: 14,
                  //           fontweight: wt500,
                  //           color: blue3F9D,
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // )
                ],
              ),
              sizedBoxHT5,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    width: width / 3.3,
                    height: height / 17,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFF9B9B9B).withOpacity(0.34),
                      ),
                    ),
                    child: Consumer<HeadCashierMainProvider>(
                      builder: (context, provider, child) {
                        return TextField(
                          onChanged: (value) {
                            provider.filterCorporateCustomers(value);
                          },
                          controller: provider.corporateSearchController,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
                            suffixIcon: provider.filteredCorporateCustomerList.length != provider.corporatesCustomerModelList.length
                                ? IconButton(
                              icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                              onPressed: () {
                                provider.clearCorporateSearch();
                              },
                            )
                                : null,
                            hintText: "Search Customer Name or Phone",
                            hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                            filled: true,
                            fillColor: Colors.transparent,
                            contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Expanded(child: corporateCutomerListBm(context)),
              Consumer<HeadCashierMainProvider>(
                builder: (context, va, _) {
                  /// ❌ No pagination if no data
                  if (va.corporateDocCount <= 0) {
                    return const SizedBox();
                  }

                  /// 📄 Total pages
                  int totalPages =
                  (va.corporateDocCount / va.corporatePageSize).ceil();
                  if (totalPages < 1) totalPages = 1;

                  /// 🔢 Page range (1–10 style)
                  int startPage =
                  (va.corporateCurrentPageIndex + 1 - 4).clamp(1, totalPages);
                  int endPage =
                  (startPage + 9).clamp(startPage, totalPages);

                  return Container(
                    width: width,
                    height: height / 17,
                    padding: EdgeInsets.only(left: width / 185),
                    decoration: BoxDecoration(
                      color: clFFFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          offset: const Offset(0, -4),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: width / 10),

                        /// ⬅ BACK + PAGE NUMBERS + ➡ NEXT
                        Row(
                          children: [
                            /// ⬅ PREVIOUS
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                    va.corporateCurrentPageIndex <= 0
                                    ? null
                                    : () => va.fetchCorporateCustomerBmAtPage(
                                  va.corporateCurrentPageIndex - 1,regionId                               ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            /// 🔄 LOADER OR PAGE NUMBERS
                            if (va.isCorporateLoading)
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: SizedBox(
                                  width: 25,
                                  height: 25,
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            else
                              Row(
                                children: [
                                  for (int i = startPage; i <= endPage; i++)
                                    InkWell(
                                      onTap: () {
                                        if (va.corporateCurrentPageIndex + 1 != i) {
                                          va.fetchCorporateCustomerBmAtPage(i - 1,regionId);
                                        }
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: width / 350),
                                        padding: EdgeInsets.all(width / 220),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            strokeAlign: 0.5,
                                            color: va.corporateCurrentPageIndex + 1 == i
                                                ? grey9B9B
                                                : Colors.transparent,
                                            width: 0.5,
                                          ),
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                        child: Text(
                                          '$i',
                                          style: TextStyle(
                                            color: va.corporateCurrentPageIndex + 1 == i
                                                ? cl000000
                                                : grey9B9B,
                                            fontSize: width / 125,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),

                            const SizedBox(width: 10),

                            /// ➡ NEXT
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                    (va.corporateCurrentPageIndex + 1) >=
                                        totalPages
                                    ? null
                                    : () => va.fetchCorporateCustomerBmAtPage(
                                  va.corporateCurrentPageIndex + 1,regionId
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: width / 10),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        );
      }),
    );
  }

}
