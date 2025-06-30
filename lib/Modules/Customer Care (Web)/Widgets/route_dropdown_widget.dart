import 'package:ant_design_flutter/ant_design_flutter.dart';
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

        return FutureBuilder<List<RouteModel>>(
          future: routeValue.getRoutesByRegionCC(context, selectedRegion),
          builder: (context, snapshot) {
            List<RouteModel> availableRoutes = [];
            if (snapshot.hasData) {
              availableRoutes = snapshot.data!;
            }

            return KeyboardAutocompleteTextFieldForRoute(
              width: width / 4,
              options: availableRoutes,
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
              autofocus: true,

              titleStyle: TextStyle(fontSize: font10,
                fontWeight:wt400 ,
                color: grey9B9B,),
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