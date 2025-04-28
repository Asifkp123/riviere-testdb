import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';

class SearchSelectWidget extends StatelessWidget {
String regionId;

  bool showSuggestions = false;

  SearchSelectWidget({super.key,required this.regionId});

  @override
  Widget build(BuildContext context) {
    return  Consumer<CashierProvider>(
        builder: (context33,cashierPro,child) {
        return AnimatedContainer(
          margin: EdgeInsets.symmetric(horizontal: 50),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              offset: Offset(0, 1),
              blurRadius: 2,
              spreadRadius: 1,
            ),
          ], color: whiteFFFF, borderRadius: BorderRadius.circular(12)),
          duration: const Duration(milliseconds: 300),
          height: cashierPro.salesExecutiveAndRouteList.isNotEmpty? 220 : 73,
          width: 800,
          child: Column(
            children: [
              Consumer<CashierProvider>(
                builder: (context25,cashierPro,child) {
                  return Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: cashierPro.searchRouteOrSeCt,
                          onChanged:(value){
        if (value.isNotEmpty) {
          cashierPro.searchSalesExecutiveOrRouteNumber(value,regionId);
        }else{
          cashierPro.salesExecutiveAndRouteList.clear();
          cashierPro. notifyListeners();
        }

                          },

                          decoration: InputDecoration(
                            hintText: 'Enter Route',
                            // suffixIcon: IconButton(
                            //   icon: Icon(Icons.clear),
                            //   onPressed: () {
                            //     cashierPro.searchRouteOrSeCt.clear();
                            //     // The listener we added will clear the list
                            //   },
                            // ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),

                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          callNext(CashierHomeScreen(), context);
                        },
                        child: Container(
                            height: 40,
                            width: 116,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: blue2C3F,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Search",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    color: whiteFFFF,
                                  ),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Icon(
                                  Icons.search_rounded,
                                  color: whiteFFFF,
                                  size: 15,
                                )
                              ],
                            )),
                      ),
                    ],
                  );
                }
              ),
              Consumer<CashierProvider>(
                builder: (context33, cashierPro, child) {
                  print("SE List length: ${cashierPro.salesExecutiveAndRouteList.length}");
                  return cashierPro.salesExecutiveAndRouteList.isNotEmpty
                      ? Expanded(
                    child: ListView.builder(
                      itemCount: cashierPro.salesExecutiveAndRouteList.length,
                      itemBuilder: (context86, index) {
                        final item = cashierPro.salesExecutiveAndRouteList[index];
                        final query = cashierPro.searchRouteOrSeCt.text;
                        final queryLower = query.toLowerCase();

                        // Check if name contains query
                        bool nameMatches = item.staffName.toLowerCase().contains(queryLower);
                        String displayText = item.staffName;

                        // Check if any route contains the query
                        String matchingRoute = "";
                        for (String route in item.routeNumber) {
                          if (route.toLowerCase().contains(queryLower)) {
                            matchingRoute = route;
                            break;
                          }
                        }

                        // If route matches and name doesn't, show the route instead
                        if (matchingRoute.isNotEmpty && !nameMatches) {
                          displayText = matchingRoute;
                        }

                        return ListTile(
                          title: RichText(
                            text: TextSpan(
                              style: DefaultTextStyle.of(context86).style,
                              children: _highlightMatchedText(displayText, query),
                            ),
                          ),
                          subtitle: Text("ID: ${item.docId}"), // Optional: show ID to verify uniqueness
                          onTap: () {
                            callNext(CashierHomeScreen(), context);
                          },
                          trailing: const Icon(
                            Icons.keyboard_arrow_right,
                            color: black1111,
                          ),
                        );
                      },
                    ),
                  )
                      : const SizedBox.shrink();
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
