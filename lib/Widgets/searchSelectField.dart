import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Constants/SizedBox.dart';
import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';

class SearchSelectWidget extends StatelessWidget {
String regionId;
String userId;

  bool showSuggestions = false;

  SearchSelectWidget({super.key,required this.regionId,required this.userId});

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierProvider>(
        builder: (context33, cashierPro, child) {
          double searchBarHeight = 64; // Height of search bar row
          double filterHeight = (cashierPro.isSearchFocused && cashierPro.selectedSearchFilter.isEmpty) ? 50 : 0;
          double listViewHeight = cashierPro.salesExecutiveAndRouteList.isNotEmpty && cashierPro.isSearchFocused
              ? 166 : 0;
          double totalHeight = searchBarHeight + filterHeight + listViewHeight + 25;
          return AnimatedContainer(
            margin: const EdgeInsets.symmetric(horizontal: 50),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400,
                    offset: Offset(0, 1),
                    blurRadius: 2,
                    spreadRadius: 1,
                  ),
                ],
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12)
            ),
            duration: const Duration(milliseconds: 300),
            height: totalHeight,
            width: 800,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Consumer<CashierProvider>(
                    builder: (context25, cashierPro, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: cashierPro.isSearchFocused ? Colors.grey.shade200 : Colors.white,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Row(
                                children: [

                                  if (cashierPro.selectedSearchFilter.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: blue3F9D.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              cashierPro.searchFieldName(cashierPro.selectedSearchFilter),
                                              style: GoogleFonts.poppins(
                                                color: blue3F9D,
                                                fontSize: 14,
                                              ),
                                            ),
                                            SizedBox(width: 4),
                                            GestureDetector(
                                              onTap: () {
                                                cashierPro.clearSearchFilter();
                                              },
                                              child: const Icon(
                                                Icons.close,
                                                size: 16,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  Expanded(
                                    child: TextField(
                                      controller: cashierPro.searchRouteOrSeCt,
                                      focusNode: cashierPro.searchFocusNode,
                                      onTap: () {
                                        cashierPro.setSearchFocused(true);
                                      },
                                      onChanged: (value) {
                                        if(cashierPro.selectedSearchFilter.isNotEmpty){
                                          cashierPro.dialyClosingStatus='';
                                          if (value.isNotEmpty) {
                                            cashierPro.searchSalesExecutiveOrRouteNumber(value, regionId);
                                          } else {
                                            cashierPro.salesExecutiveAndRouteList.clear();
                                            cashierPro.notifyListeners();
                                          }
                                          cashierPro.notifyListeners();
                                        }
                                      },
                                       readOnly: cashierPro.selectedSearchFilter.isEmpty?true:false,
                                      decoration: InputDecoration(
                                        hintText: cashierPro.selectedSearchFilter.isEmpty
                                            ? 'Search...'
                                            : 'Search in ${cashierPro.searchFieldName(cashierPro.selectedSearchFilter)}',
                                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                                        suffixIcon: cashierPro.searchRouteOrSeCt.text.isNotEmpty
                                            ? IconButton(
                                          icon: const Icon(Icons.clear),
                                          onPressed: () {
                                            cashierPro.searchRouteOrSeCt.clear();
                                            cashierPro.salesExecutiveAndRouteList.clear();
                                            cashierPro.notifyListeners();
                                          },
                                        )
                                            : (cashierPro.isSearchFocused
                                            ? IconButton(
                                          icon: const Icon(Icons.close),
                                          onPressed: () {
                                            cashierPro.setSearchFocused(false);
                                            FocusScope.of(context).unfocus();
                                          },
                                        )
                                            : null),
                                        border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // GestureDetector(
                          //   onTap: () {
                          //     if (cashierPro.selectedSearchFilter.isNotEmpty) {
                          //     if (cashierPro.searchRouteOrSeCt.text.isNotEmpty) {
                          //       cashierPro.searchSalesExecutiveOrRouteNumber(cashierPro.searchRouteOrSeCt.text, regionId);
                          //     } else {
                          //       cashierPro.salesExecutiveAndRouteList.clear();
                          //       cashierPro.notifyListeners();
                          //     }
                          //     }
                          //
                          //   },
                          //   child: Container(
                          //     height: 40,
                          //     width: 116,
                          //     decoration: BoxDecoration(
                          //       borderRadius: BorderRadius.circular(30),
                          //       color: blue2C3F,
                          //     ),
                          //     child: Row(
                          //       mainAxisAlignment: MainAxisAlignment.center,
                          //       children: [
                          //         Text(
                          //           "Search",
                          //           style: GoogleFonts.poppins(
                          //             fontWeight: FontWeight.w500,
                          //             fontSize: 14,
                          //             color: whiteFFFF,
                          //           ),
                          //         ),
                          //         const SizedBox(
                          //           width: 5,
                          //         ),
                          //         const Icon(
                          //           Icons.search_rounded,
                          //           color: whiteFFFF,
                          //           size: 15,
                          //         )
                          //       ],
                          //     ),
                          //   ),
                          // ),
                        ],
                      );
                    }
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: (cashierPro.isSearchFocused && cashierPro.selectedSearchFilter.isEmpty) ? 50 : 0,
                  child: cashierPro.isSearchFocused && cashierPro.selectedSearchFilter.isEmpty
                      ? Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              cashierPro.setSearchFilter('SALES_EXECUTIVE');
                              cashierPro.searchRouteOrSeCt.clear();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text_Widget(
                                text: 'Sales Executive',
                                fontSize: font14,
                                fontweight: wt400,
                                color: blue3F9D,
                              ),
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              cashierPro.setSearchFilter('ROUTE');
                              cashierPro.searchRouteOrSeCt.clear();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text_Widget(
                                text: 'Route',
                                fontSize: font14,
                                fontweight: wt400,
                                color: blue3F9D,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ): const SizedBox.shrink(),
                ),

                Consumer<CashierProvider>(
                  builder: (context33, cashierPro, child) {
                    Set<String> shownRoutes = {};
                    return cashierPro.salesExecutiveAndRouteList.isNotEmpty && cashierPro.isSearchFocused
                        ? Expanded(
                      child: ListView.builder(
                        itemCount: cashierPro.salesExecutiveAndRouteList.length,
                        shrinkWrap: true,
                        itemBuilder: (context86, index) {
                          final item = cashierPro.salesExecutiveAndRouteList[index];
                          final query = cashierPro.searchRouteOrSeCt.text;
                          final queryLower = query.toLowerCase();

                          bool nameMatches = item.staffName.toLowerCase().contains(queryLower);
                          String displayText = item.staffName;
                          String matchingRoute = "";

                          for (String route in item.routeNumber) {
                            if (route.toLowerCase().contains(queryLower)) {
                              matchingRoute = route;
                              break;
                            }
                          }

                          // If route matches and name doesn't, show the route instead
                          if (matchingRoute.isNotEmpty && !nameMatches) {
                            if (shownRoutes.contains(matchingRoute)) {
                              return SizedBox.shrink(); // Skip duplicates
                            }
                            shownRoutes.add(matchingRoute);
                            displayText = matchingRoute;
                          }

                          return ListTile(
                            title: RichText(
                              text: TextSpan(
                                style: DefaultTextStyle.of(context86).style,
                                children: _highlightMatchedText(displayText, query),
                              ),
                            ),
                            subtitle: Text("ID: ${item.docId}"),
                            onTap: () async {

                              print("🔥 BEFORE PASS ROUTE: ${item.routeNumber}");
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                              cashierPro.selectCashierDate(day);
                              cashierPro.clearHomeSearchCt();
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) => const Center(child: CircularProgressIndicator()),
                              );

                              try {
                                cashierPro.clearSettlementControllers();
                                if (item.searchType != "ROUTE") {
                                  print(item.staffId+' FKNERFJKERF ');
                                  await cashierPro.fetchDailyClosingStatusUnified(
                                    regionID: regionId,
                                    from: 'EXECUTIVE',
                                    id: item.staffId,
                                  );

                                  cashierPro.fetchCreditAmount(item.staffId);
                                  cashierPro.checkSettlementStatus(item.staffId,firstDate,endDate);
                                  String queryId = "QUERY${DateTime.now().millisecondsSinceEpoch}";
                                  await cashierPro.fetchSeOrRouteSalesReport(item.staffId, firstDate, endDate, isSalesmenRequired: true);
                                  cashierPro.updatePendingAmountAfterFetch();
                                  cashierPro.setSearchFocused(false);
                                  FocusScope.of(context).unfocus();
                                  await cashierPro.fetchStoreStatusForCashier(
                                    item.regionId, '',item.staffId, 'SALES_EXECUTIVE', firstDate, endDate,);
                                  await cashierPro.fetchSettlementDetails(
                                    item.staffId,
                                    day,
                                    isRoute: false,
                                  );
                                  Navigator.of(context).pop(); // Close loading dialog
                                  cashierPro.setSearchStaffDetails(
                                      item.staffJobRole,item.staffName,item.staffId,item.staffPhone, item.searchType,
                                      item.routeNumber, item.creditLimit);
                                  cashierPro.clearRouteBool();
                                  callNext(
                                    CashierHomeScreen(
                                      docId: item.docId,
                                      fromWhere: 'SALES_EXECUTIVE',
                                      regionId: item.regionId,
                                      routeNumber: item.routeNumber.first,
                                      searchedModel: item,queryId: queryId, cashierId:userId,
                                      staffName: item.staffName,
                                      routeList: item.routeNumber.join(','),staffJobRole: item.staffJobRole,
                                      isSalesmenRequired: false,
                                    ),
                                    context,
                                  );
                                  cashierPro.setDriverSelected(true);
                                }
                                else {
                                  String queryId = "QUERY${DateTime.now().millisecondsSinceEpoch}";
                                  String selectedRoute = matchingRoute.isNotEmpty ? matchingRoute : item.routeNumber.first;
                                  cashierPro.setSelectedRoute(selectedRoute);
                                  await cashierPro.fetchDailyClosingStatusUnified(
                                    regionID: regionId,
                                    from: 'ROUTE',
                                    id: selectedRoute,
                                  );

                                  print(' KFJEFKER F '+selectedRoute);

                                  // await cashierPro.checkSalesmanExistOrNotInRoute(item.regionId, item.routeNumber.first);
                                  await cashierPro.checkSalesmanExistOrNotInRoute(item.regionId, selectedRoute);
                                  final firstSalesman = cashierPro.searchedSalesMansList.first;
                                  if (firstSalesman.staffJobRole == "Driver" || firstSalesman.staffJobRole == "Sales Executive") {
                                    cashierPro.setDriverSelected(true);
                                  } else {
                                    cashierPro.setDriverSelected(false);
                                  }
                                  if (cashierPro.searchedSalesMansList.isNotEmpty) {
                                    cashierPro.fetchCreditAmount(cashierPro.searchedSalesMansList.first.staffId);
                                    cashierPro.checkSettlementStatus(cashierPro.searchedSalesMansList.first.staffId,firstDate,endDate);
                                    final firstDoc = cashierPro.searchedSalesMansList.first.docId;
                                    print("idddddddddddddddd"+firstDoc);
                                    // cashierPro.setDriverSelected(true);
                                    await cashierPro.fetchSeOrRouteSalesReport(firstDoc, firstDate, endDate,isSalesmenRequired: true);
                                    cashierPro.setSearchFocused(false);
                                    cashierPro.setSalesmanSelection();
                                    FocusScope.of(context).unfocus();
                                    await cashierPro.fetchStoreStatusForCashier(
                                      item.regionId, item.routeNumber.first, item.docId, 'ROUTE', firstDate, endDate,
                                    );
                                    await cashierPro.fetchSettlementDetails(
                                      firstDoc,
                                      day,
                                      isRoute: false,
                                    );
                                    cashierPro.setSearchStaffDetails(cashierPro.searchedSalesMansList.first.staffJobRole,
                                        cashierPro.searchedSalesMansList.first.staffName,
                                        cashierPro.searchedSalesMansList.first.staffId,
                                        cashierPro.searchedSalesMansList.first.staffPhone,
                                        "ROUTE",
                                        item.routeNumber
                                            .where((r) => r.contains(cashierPro.searchRouteOrSeCt.text))
                                            .toList(),
                                        cashierPro.searchedSalesMansList.first.creditLimit);
                                    cashierPro.clearRouteBool();
                                    Navigator.of(context).pop(); // Close loading dialog
                                    callNext(
                                      CashierHomeScreen(
                                        docId: firstDoc,
                                        fromWhere: 'ROUTE',
                                        regionId: item.regionId,
                                        routeNumber: selectedRoute,
                                        searchedModel: item, queryId: queryId,cashierId:userId,
                                        staffName: item.staffName,
                                        routeList: item.routeNumber.join(','),staffJobRole: item.staffJobRole,
                                        isSalesmenRequired: true,

                                      ),
                                      context,
                                    );

                                  } else {
                                    Navigator.of(context).pop(); // Close if no results
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('No salesman found for this route.')),
                                    );
                                  }
                                }




                              } catch (e) {
                                Navigator.of(context).pop(); // Ensure dialog is closed on error
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Error: $e')),
                                );
                              }
                            },
                            trailing: const Icon(
                              Icons.keyboard_arrow_right,
                              color: black1111,
                            ),
                          );
                        },
                      ),
                    ): const SizedBox.shrink();
                  },
                ),
              ],
            ),
          );
        }
    );
  }

  Widget _buildRouteItem(String routeName) {
    return GestureDetector(
      onTap: () {
        print('Selected: $routeName');
      },
      child: Column(
        children: [
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  routeName,
                  style: const TextStyle(fontSize: 16),
                ),
                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }


List<TextSpan> _highlightMatchedText(String text, String query) {
  if (query.isEmpty) {
    return [TextSpan(text: text)];
  }

  final List<TextSpan> spans = [];
  final String textLower = text.toLowerCase();
  final String queryLower = query.toLowerCase();

  int start = 0;
  int matchIndex;

  while ((matchIndex = textLower.indexOf(queryLower, start)) != -1) {
    // Add non-matching text before the match
    if (matchIndex > start) {
      spans.add(TextSpan(
        text: text.substring(start, matchIndex),
        style: const TextStyle(fontWeight: FontWeight.normal),
      ));
    }

    // Add matching text with highlighting
    spans.add(TextSpan(
      text: text.substring(matchIndex, matchIndex + query.length),
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.blue, // Or any highlight color you prefer
      ),
    ));

    // Update start position for next iteration
    start = matchIndex + query.length;
  }

  // Add any remaining text after the last match
  if (start < text.length) {
    spans.add(TextSpan(
      text: text.substring(start),
      style: const TextStyle(fontWeight: FontWeight.normal),
    ));
  }

  return spans;
}
}
