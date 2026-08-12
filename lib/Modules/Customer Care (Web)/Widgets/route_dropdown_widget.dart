import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class RouteSelector extends StatelessWidget {
  final FocusNode? routeFocusNode;
  final FocusNode? locationFocusNode;

  const RouteSelector({
    super.key,
    this.routeFocusNode,
    this.locationFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, routeValue, child) {
        final selectedRegion = routeValue.regionName;

        return FutureBuilder<List<String>>(
          future: routeValue.getRoutesByRegionCC(context, selectedRegion),
          builder: (context, snapshot) {
            final bool isFetching = routeValue.routesLoading ||
                (selectedRegion.isNotEmpty &&
                    snapshot.connectionState == ConnectionState.waiting);

            if (isFetching) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "  Route",
                    style: TextStyle(
                      fontSize: font10,
                      fontWeight: wt400,
                      color: grey9B9B,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Container(
                    width: width / 4,
                    height: 35,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: greyDADA.withOpacity(0.5)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Fetching routes...",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w300,
                            color: grey5454,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: blue8ED0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }

            List<String> availableRoutes = [];
            if (snapshot.hasData) {
              availableRoutes = snapshot.data!;
            }

            return KeyboardAutocompleteTextField(
              width: width / 4,
              options: availableRoutes,
              title: 'Route',
              hintText: 'Select Routes',
              hintStyle: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w300,
                color: grey5454,
                fontFamily: 'Poppins',
              ),
              dropdownHeight: 250,
              focusNode: routeFocusNode,
              nextFocusNode: locationFocusNode,
              autofocus: false,
              titleStyle: TextStyle(
                fontSize: font10,
                fontWeight: wt400,
                color: grey9B9B,
              ),
              controller: routeValue.routeController,
              onOptionSelected: (String selection) async {
                routeValue.setRoute(selection, routeValue.routeID);
                routeValue.setRouteSelection(selection);
                routeValue.changeRoutId(selection);

                print("Selected route: $selection");
                List<String> routesLocation =
                    await routeValue.getLocationByRoutesCC(context, selection);
                print(
                    "Selected route: $selection, Available Locations: $routesLocation");
                await routeValue.getBuldingNameByLocationCCForNew(
                  selectedRegion,
                  selection,
                  "",
                  filterByRoute: true,
                );
                if (routeValue.buildingsList.isNotEmpty) {
                  final b = routeValue.buildingsList.firstWhere(
                    (element) => element.section.isNotEmpty,
                    orElse: () => routeValue.buildingsList.first,
                  );
                  if (b.section.isNotEmpty) {
                    routeValue.setSectionNo(b.section);
                    await routeValue.fetchStaffByRouteAndSection(
                      selection,
                      b.section,
                      region: selectedRegion,
                    );
                  }
                }
                try {
                  final salesExPro = Provider.of<SalesExecutiveProvider>(
                      context,
                      listen: false);
                  if (selectedRegion.isNotEmpty) {
                    salesExPro.fetchLocation(selection, selectedRegion);
                  }
                } catch (e) {
                  print("Error fetching location on route selection: $e");
                }
              },
            );
          },
        );
      },
    );
  }
}
