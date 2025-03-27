import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:provider/provider.dart';

import '../../Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../views/AdvancedSearch.dart';

class RouteSelector extends StatelessWidget {
  // final CustomerFormData customerFormData; // Pass focus nodes via this object

  const RouteSelector({ super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, routeValue, child) {
        final selectedRegion = routeValue.regionName;

        return FutureBuilder<List<String>>(
          future: routeValue.getRoutesByRegionCC(context, selectedRegion),
          builder: (context, snapshot) {
            List<String> availableRoutes = [];
            if (snapshot.hasData) {
              availableRoutes = snapshot.data!;
            }

            return KeyboardAutocompleteTextField(
              width: MediaQuery.of(context).size.width / 3,
              options: availableRoutes,
              title: 'Route',
              hintText: 'Select Routes',
              dropdownHeight: 250,
              // focusNode: customerFormData.routeFocus,
              // nextFocusNode: customerFormData.locationFocus,
              autofocus: true,
              controller: routeValue.routeController,
              onOptionSelected: (String selection) async {
                routeValue.setroute(selection);
                routeValue.setRouteSelection(selection);

                print("Selected route: $selection");
                List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection);
                print("Selected route: $selection, Available Locations: $routesLocation");
              },
            );
          },
        );
      },
    );
  }
}