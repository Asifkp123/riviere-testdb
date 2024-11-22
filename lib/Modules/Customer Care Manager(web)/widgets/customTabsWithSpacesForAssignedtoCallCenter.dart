import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Customers_on_vacation.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/PhoneOrdersforCustomerCareManager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/newCustomers.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';

class CustomTabsForAssignedToCallCenter extends StatelessWidget {
 CustomTabsForAssignedToCallCenter({super.key});


  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    final tabProvider = Provider.of<MainProvider>(context);

    return Column(
      children: [
        sizedBoxHT16,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildTab(
                iconsize: 3,
                image: "assets/images/clear_all.png",
                label: "All",
                index: 0,
                width: width
            ),
            _buildTab(
                iconsize: 4,
                image: "assets/images/pending_actions.png",
                label: "Pending",
                index: 1,
                width: width
            ),
            _buildTab(
                iconsize: 4,
                image: "assets/images/ticketraisedicon.png",
                label: "Tickets Raised",
                index: 2,
                width: width
            ),
            _buildTab(
                iconsize: 4,
                image: "assets/images/phoneordericon.png",
                label: "Phone Orders",
                index: 3,
                width: width
            ),
            _buildTab(
                iconsize: 4,
                image: "assets/images/location icon.png",
                label: "Location Shifted",
                index: 4,
                width: width
            ),
            _buildTab(
                iconsize: 4,
                image: "assets/images/on vacationicon.png",
                label: "On vacation",
                index: 5,
                width: width
            ),
            _buildTab(
                iconsize: 4,
                image: "assets/images/spliticon.png",
                label: "Split Account",
                index: 6,
                width: width
            ),
            _buildTab(
                iconsize: 4,
                image: "assets/images/otherr.png",
                label: "Other",
                index: 7,
                width: width
            ) ,
            _buildTab(
                iconsize: 4,
                image: "assets/images/group_add.png",
                label: "New Customer",
                index: 8,
                width: width
            ),
          ],
        ),
        sizedBoxHT26,
        Expanded(
          child: IndexedStack(
            index: tabProvider.selectedPageIndex,
            children: [
              TabContent(tabName: "All"),
              TabContent(tabName: "Pending"),
              TabContent(tabName: "Tickets Raised"),
              TabContent(tabName: "Phone Orders"),
              TabContent(tabName: "Location Shifted"),
              TabContent(tabName: "On vacation"),
              TabContent(tabName: "Split Account"),
              TabContent(tabName: "Other"),
              TabContent(tabName: "New Customer"),
            ],
          ),
        ),
      ],
    );
  }

 Widget _buildTab({
   required String label,
   required int index,
   required String image,
   required double iconsize,
   required double width,
 }) {

   return Consumer<MainProvider>(
     builder: (context,value,child) {
       return GestureDetector(
         onTap: () {
          value.setPageIndex(index);
         },
         child: Container(
           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
           decoration: BoxDecoration(
             color: value.selectedPageIndex == index ? blue8ED0 : Colors.white,
             boxShadow: [
               BoxShadow(
                 color: Colors.black.withOpacity(0.1),
                 blurRadius: 4,
                 offset: const Offset(0, 2),
               ),
               BoxShadow(
                 color: Colors.black.withOpacity(0.2),
                 blurRadius: 6,
                 spreadRadius: -0.25,
                 offset: const Offset(0, 4),
               ),
             ],
             borderRadius: BorderRadius.circular(16),
           ),
           child: Row(
             children: [
               Image.asset(
                 image,
                 scale: iconsize,
                 color: value.selectedPageIndex == index ? Colors.white : grey5454,
               ),
               sizedBoxWT5,
               Text(
                 label,
                 style: TextStyle(
                   fontSize: width / 105,
                   color: value.selectedPageIndex == index ? Colors.white : grey5454,
                   fontWeight: FontWeight.w400,
                 ),
               ),
             ],
           ),
         ),
       );
     }
   );
 }

}

class TabContent extends StatelessWidget {
  final String tabName;

  TabContent({required this.tabName});
  ScrollController verticalScrollCT= ScrollController();

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return tabName=="All"?Text("All page"):
    tabName=="Pending"?Text("Pending page"):
    tabName=="Tickets Raised"?Text("Tickets Raised Page"):
    tabName=="Phone Orders"?PhoneOrdersForCustomerCareManager():
    tabName=="Location Shifted"?Text("Location Shifted page"):
    tabName=="On vacation"?CustomersOnVacation():
    tabName=="Split Account"?Text("Split Account Page"):
    tabName=="Other"?Text("Other page"):
    tabName=="New Customer"?NewCustomers():
    Text("All pages will shown here");
  }
}
