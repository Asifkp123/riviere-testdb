import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Salesman/views/homeScreen/widgets/customTabBar.dart';

// class SalesmanAssignedHomeScreen extends StatefulWidget {
//    const SalesmanAssignedHomeScreen({super.key});
//
//   @override
//   State<SalesmanAssignedHomeScreen> createState() => _SalesmanAssignedHomeScreenState();
// }
//
// class _SalesmanAssignedHomeScreenState extends State<SalesmanAssignedHomeScreen> {
//   String selectedCategory = "Pending";
//
//   void onCategorySelected(String category) {
//     setState(() {
//       selectedCategory = category;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//         child: Column(
//           children: [
//             sizedBoxHT10,
//             CustomTabBar(
//                 onCategorySelected: onCategorySelected),
//             sizedBoxHT10,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 SearchBar_Widget(
//                     label: 'Search',
//                    length: width/1.5,
//                 ),
//                Container(
//                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//                  decoration: BoxDecoration(
//                    borderRadius: BorderRadius.circular(14),
//                    color: Colors.blue
//                  ),
//                  child: Row(
//                    children: [
//                      Image.asset("assets/icons/inventory_Icon.png",scale: 3,),
//                      sizedBoxWT10,
//                      Text_Widget(text: "Reports", fontSize: font14,fontweight: FontWeight.w500,color: whiteFFFF,)
//
//                    ],
//                  ),
//                )
//               ],
//             ),
//             getContentForSelectedCategory(selectedCategory),
//
//           ],
//         ),
//       ),
//     );
//   }
//   Widget getContentForSelectedCategory(String category) {
//     switch (category) {
//       case "Pending":
//         return const Text("pending content");
//       case "Completed":
//         return const Text("completed content");
//       case "Cancelled":
//         return const Text("cancelled content");
//       default:
//         return const Center(child: Text("No Orders Available"));
//     }
//   }
// }

import 'package:provider/provider.dart';

import '../../../../../Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import '../../../../../Salesman/views/homeScreen/widgets/floorListViewSection.dart';
import '../../../../../Salesman/views/homeScreen/widgets/modeSection.dart';
import '../../../../../Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import '../widgets/salesmanAssigned_OrderDetails.dart';


class SalesmanAssignedHomeScreen extends StatelessWidget {
  const SalesmanAssignedHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<MainProvider>(
          builder: (context,val,child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  sizedBoxHT10,
                  CustomTabBar(
                    onCategorySelected: (category) {
                     val.setSelectedSalesmanCategory(category);
                    },
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SearchBar_Widget(
                        label: 'Search',
                        length: width / 1.5,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: blue8ED0,
                        ),
                        child: Row(
                          children: [
                            Image.asset("assets/icons/inventory_Icon.png", scale: 3),
                           sizedBoxWT10,
                            const Text_Widget(
                              text: "Reports",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
              
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.corporate_fare_outlined,
                        size: 12,
                        color: black0000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'Building',
                        fontSize: font12,
                        color: grey8181,
                      ),
                      sizedBoxWT5,
                      const Image(
                        image: AssetImage('assets/icons/stackIcon.png'),
                        width: 12,
                        color: black0000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'floor',
                        fontSize: font12,
                        color: grey8181,
                      ),
                      sizedBoxWT5,
                      const Icon(
                        Icons.circle,
                        size: 12,
                        color: greenCF08,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'New',
                        fontSize: font12,
                        color: grey8181,
                      ),
                      sizedBoxWT5,
                      const Icon(
                        Icons.remove_circle,
                        size: 12,
                        color: red30000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'DND',
                        fontSize: font12,
                        color: grey8181,
                      ),
                      sizedBoxWT5,
                    ],
                  ),
                  sizedBoxHT20,
                  Modesection(
                      onModeSelected:
                      val.onModeSelected),
                  sizedBoxHT10,
                  const DeliveryInfoCardWidgets(
                      showFloorToggleButton: false,
                      showDeliveryButton: false,
                      locationName: "109 A - SHADIYA STC BUILDING",
                      bottleCount: '100'),

                  sizedBoxHT10,
                  Consumer<MainProvider>(
                    builder: (context, categoryProvider, child) {
                      return getContentForSelectedCategory(categoryProvider.selectedSalesmanCategory);
                    },
                  ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder:  (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SalesmanAssignedOrderDetails(isCancelled: false,),
          );
        },);
      case "Completed":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder:  (context, index) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: SalesmanAssignedOrderDetails(isCancelled: false,),
            );
          },);
      case "Cancelled":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder:  (context, index) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: SalesmanAssignedOrderDetails(isCancelled: true,),
            );
          },);
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
