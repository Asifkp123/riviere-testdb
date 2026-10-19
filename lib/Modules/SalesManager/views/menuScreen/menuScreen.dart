import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/homeScreen_Customers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/drivers_main_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Customer Care Manager(web)/views/newCustomers.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import 'new_customers.dart';

class MenuScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedregion;
   MenuScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedregion});

  @override
  Widget build(BuildContext context) {
    final admin = Provider.of<SalesManagerMainProvider>(context, listen: false);

    return Scaffold(
        backgroundColor: whiteF7F7,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                ListContainer(
                    text: "Customers",
                    icon: "assets/icons/user-group.png",
                    onPressed: () async {
          
                        admin.getCustomersDetailsSalesManager(addedregion);
                      print(admin.customersListSalesManager.length);
                      print("wsedrtyu");
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CustomersHomeScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:addedregion),
                          ));
                    }),
                sizedBoxHT10,
                ListContainer(
                    text: "Drivers",
                    icon: "assets/icons/driverNew.png",
                    scale: 4.5,
                    onPressed: () {
                      admin.getActiveDriver(addedregion);
                      admin.getVacationDriver(addedregion);
                      admin.getInactiveDriver(addedregion);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DriversMainScreen(addedById: addedById,), // ✅ Correct usage
                        ),
                      );
                    }
          
                ),
                sizedBoxHT10,
                ListContainer(
                    text: "Inactive Customers",
                    icon: "assets/icons/user-group.png",
                    onPressed: () {
                      admin.getSalesExecutiveName();
                      admin.getRouteNumbersForSalesExecutive();
                      admin.clearAllSelections();
                      admin.getSalesManagerCustomerDetails();
                      print(addedregion+"edd");
                      admin.getCustomersDetailsSalesManagerInactive(addedregion);
                      print(admin.customersListSalesManagerInactive.length.toString());
                      callNext(NewCustomersForSalesManager(addedRegion: addedregion,), context);
                    })
              ],
            ),
          ),
        ));
  }
}

class ListContainer extends StatelessWidget {
  const ListContainer(
      {super.key,
      this.iconBackgroundColor,
      this.iconColor,
      required this.text,
      required this.icon,
      required this.onPressed,
      this.scale});
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final String icon;
  final String text;
  final VoidCallback onPressed;
  final double? scale;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CircleAvatar(
                radius: 18,
                backgroundColor:
                    iconBackgroundColor ?? Color.fromRGBO(0, 142, 208, 0.15),
                child: Image.asset(
                  icon,
                  scale: scale ?? 4,
                  color: iconColor ?? blue8ED0,
                )),
            sizedBoxWT10,
            Text_Widget(
              text: text,
              fontweight: wt500,
              fontSize: 14,
            ),
            Spacer(),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: grey5454,
            )
          ],
        ),
      ),
    );
  }
}
