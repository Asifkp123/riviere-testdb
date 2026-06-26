import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';

class RouteSelectorSalesManager extends StatelessWidget {
  final double? customWidth;
  final bool enabled;
  const RouteSelectorSalesManager({super.key, this.customWidth, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, routeValue, child) {
        if (!enabled) {
          return SizedBox(
            width: customWidth ?? (isMobile ? null : width / 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Route',
                  style: TextStyle(
                    fontSize: font10 + 2,
                    fontWeight: wt400,
                    color: grey9B9B,
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextFormField(
                    controller: routeValue.routeController,
                    readOnly: true,
                    enabled: false,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    style: TextStyle(
                      fontSize: font10 + 2,
                      fontWeight: wt400,
                      color: grey5454,
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        // Show loading indicator if routes are still loading
        if (routeValue.routesLoading) {
          return SizedBox(
            width: customWidth ?? (isMobile ? null : width / 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Route',
                  style: TextStyle(
                    fontSize: font10 + 2,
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
                      const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Loading routes...',
                        style: TextStyle(fontSize: font10 + 2, color: grey5454),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        // Ensure all routes are strings and non-empty
        final routeOptions = routeValue.availableRoutes
            .map((r) => r.routeNo.toString().trim())
            .where((r) => r.isNotEmpty)
            .toList();
        
        print("📋 RouteSelectorSalesManager - Final route options (${routeOptions.length}): $routeOptions");

        return KeyboardAutocompleteTextField(
          showOptionsWhenEmpty: false,
          width: customWidth ?? (isMobile ? null : width / 3),
          options: routeOptions,
          title: 'Route',
          hintText: 'Select Routes',
          hintStyle: TextStyle(
            fontSize: font10 + 2,
            fontWeight: FontWeight.w300,
            color: grey5454,
            fontFamily: 'Poppins',
          ),
          dropdownHeight: 250,
          autofocus: false,
          titleStyle: TextStyle(
            fontSize: font10 + 2,
            fontWeight: wt400,
            color: grey9B9B,
          ),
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
              print("✅ RouteSelectorSalesManager - Found routeId for $selection: $foundRouteId");
            } catch (e) {
              // If not found in availableRoutes, generate or use existing
              foundRouteId = routeValue.routeID.isNotEmpty 
                  ? routeValue.routeID 
                  : routeValue.generateRouteId(selection);
              print("⚠️ RouteSelectorSalesManager - RouteId not found in availableRoutes, using: $foundRouteId");
            }
            
            routeValue.setRoute(selection, foundRouteId ?? routeValue.generateRouteId(selection));
            routeValue.setRouteSelection(selection);

            print("✅ RouteSelectorSalesManager - Selected route: $selection (ID: ${foundRouteId ?? 'generated'})");
            List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection);
            print("📍 RouteSelectorSalesManager - Available Locations for route $selection: $routesLocation");
          },
        );
      },
    );
  }
}
