import 'package:ant_design_flutter/ant_design_flutter.dart' hide Colors;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../views/AdvancedSearch.dart';

class RouteSelector extends StatelessWidget {
  // final CustomerFormData customerFormData; // Pass focus nodes via this object

  const RouteSelector({ super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, routeValue, child) {
        final selectedRegion = routeValue.regionName;
        final isMobile = width < 600;

        return FutureBuilder<List<String>>(
          key: ValueKey(selectedRegion), // Force rebuild when region changes
          future: routeValue.getRoutesByRegionCC(context, selectedRegion),
          builder: (context, snapshot) {
            List<String> availableRoutes = [];
            if (snapshot.hasData) {
              availableRoutes = snapshot.data!;
              print("🔵 RouteSelector - Available routes (${availableRoutes.length}): $availableRoutes");
            } else if (snapshot.hasError) {
              print("❌ RouteSelector - Error: ${snapshot.error}");
            } else if (snapshot.connectionState == ConnectionState.waiting) {
              print("⏳ RouteSelector - Loading routes for region: $selectedRegion");
            }

            // Show loading indicator if routes are still loading
            if (snapshot.connectionState == ConnectionState.waiting) {
              return SizedBox(
                width: isMobile ? width * 0.55 : width / 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Route',
                      style: TextStyle(
                        fontSize: font10,
                        fontWeight: wt400,
                        color: grey9B9B,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Loading routes...',
                            style: TextStyle(fontSize: font10, color: grey5454),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }

            // Ensure all routes are strings and non-empty
            final routeOptions = availableRoutes
                .map((r) => r.toString().trim())
                .where((r) => r.isNotEmpty)
                .toList();
            
            print("📋 RouteSelector - Final route options (${routeOptions.length}): $routeOptions");

            return KeyboardAutocompleteTextField(

              // Mobile-friendly width so the field is tappable and dropdown has room
              width: isMobile ? width * 0.55 : width / 3,
              options: routeOptions,
              title: 'Route',
              hintText: 'Select Routes',
              hintStyle:const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w300,
                color: grey5454,
                fontFamily: 'Poppins',
              ),

              dropdownHeight: 250,
              // focusNode: customerFormData.routeFocus,
              // nextFocusNode: customerFormData.locationFocus,
              autofocus: false,

              titleStyle: TextStyle(fontSize: font10,
                fontWeight:wt400 ,
                color: grey9B9B,),
              controller: routeValue.routeController,
              onOptionSelected: (String selection) async {
                // Find the routeId from availableRoutes if possible
                String? foundRouteId;
                try {
                  final routeModel = routeValue.availableRoutes.firstWhere(
                    (route) => route.routeNo == selection,
                    orElse: () => throw StateError('Route not found'),
                  );
                  foundRouteId = routeModel.routeId;
                  print("✅ Found routeId for $selection: $foundRouteId");
                } catch (e) {
                  // If not found in availableRoutes, generate or use existing
                  foundRouteId = routeValue.routeID.isNotEmpty ? routeValue.routeID : routeValue.generateRouteId(selection);
                  print("⚠️ RouteId not found in availableRoutes, using: $foundRouteId");
                }
                
                routeValue.setRoute(selection, foundRouteId ?? routeValue.generateRouteId(selection));
                routeValue.setRouteSelection(selection);

                print("✅ Selected route: $selection (ID: ${foundRouteId ?? 'generated'})");
                List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection);
                print("📍 Available Locations for route $selection: $routesLocation");
              },
            );
          },
        );
      },
    );
  }
}