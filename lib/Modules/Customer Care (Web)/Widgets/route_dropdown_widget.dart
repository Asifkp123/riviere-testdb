import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:provider/provider.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../views/AdvancedSearch.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';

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
            List<String> availableRoutes = [];
            if (snapshot.hasData) {
              availableRoutes = snapshot.data!;
            }

            return KeyboardAutocompleteTextField(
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
              focusNode: routeFocusNode,
              nextFocusNode: locationFocusNode,
              autofocus: false,

              titleStyle: TextStyle(fontSize: font10,
                fontWeight:wt400 ,
                color: grey9B9B,),
              controller: routeValue.routeController,
              onOptionSelected: (String selection) async {
                routeValue.setRoute(selection,routeValue.routeID);
                routeValue.setRouteSelection(selection);

                print("Selected route: $selection");
                List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection);
                print("Selected route: $selection, Available Locations: $routesLocation");
                try {
                  final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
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