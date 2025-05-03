import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/modelsScreen/percentage_Model.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/customerCardWidget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import 'package:provider/provider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/models/adminModels.dart';
import '../../../../Driver/Provider/Driver_provider.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../controllers/Route_Controllers.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import 'active_customer_details_for_route.dart';


// class CustomersForRoute extends StatelessWidget {
//   final StaffDetailsClass? executive;
//   final bool isSalesExecutive;
//   final bool isSalesMen;
//   const CustomersForRoute({super.key,
//     this.executive,
//     this.isSalesExecutive = false,
//     this.isSalesMen = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(
//         title: "Customers",
//         fontSize: 16,
//         fontWeight: wt600,
//       ),
//       body: Consumer<SalesManagerMainProvider>(
//         builder: (context, customerProvider, child) {
//           return SingleChildScrollView(
//             child: Column(
//               children: [
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                   child: SearchBar_Widget(
//                     label: "Search Customer",
//                     textColor: grey5454,
//                     iconColor: grey5454,
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                   child: (isSalesExecutive && customerProvider.customerListForExecutive.isEmpty) ||
//                       (!isSalesExecutive && customerProvider.customerListForSalesMen.isEmpty)
//                       ? Center(
//                       child: Text(
//                           "No Customers Found for this ${isSalesExecutive ? 'Executive' : 'Salesman'}",
//                           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)
//                       )
//                   )
//                       : ListView.builder(
//                     shrinkWrap: true,
//                     itemCount: isSalesExecutive
//                         ? customerProvider.customerListForExecutive.length
//                         : customerProvider.customerListForSalesMen.length,
//                     physics: const NeverScrollableScrollPhysics(),
//                     itemBuilder: (context, index) {
//                       final customerItem = isSalesExecutive
//                           ? customerProvider.customerListForExecutive[index]
//                           : customerProvider.customerListForSalesMen[index];
//                       return InkWell(
//                         onTap: (){
//                           callNext(const ActiveCustomerDetailsForRoute(), context);
//                         },
//                         child:  Padding(
//                           padding: const EdgeInsets.only(bottom: 10),
//                           child: Container(
//                               decoration: BoxDecoration(
//                                 color: whiteFFFF,
//                                 borderRadius: BorderRadius.circular(14),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
//                                 child: CustomerCardWidget(
//                                   showContactButtons: true,
//                                   items: customerItem,
//                                   isSalesExecutive: isSalesExecutive,
//                                 ),
//                               )
//
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 sizedBoxHT10,
//                 // Container(
//                 //   width: MediaQuery.of(context).size.width,
//                 //   padding: const EdgeInsets.symmetric(vertical: 12),
//                 //   color: blueF3FF,
//                 //   child: Center(
//                 //     child: PrimaryButton_Widget(
//                 //       text: 'Show More',
//                 //       onPressed: customerProvider.loadMoreItems, // Calls loadMoreItems to show all
//                 //       backgroundColor: blue8ED0,
//                 //       height: 48,
//                 //     ),
//                 //   ),
//                 // ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

class CustomersForRoute extends StatelessWidget {
  final StaffDetailsClass? executive;
  final bool isSalesExecutive;
  final bool isSalesMen;

  const CustomersForRoute({
    super.key,
    this.executive,
    this.isSalesExecutive = false,
    this.isSalesMen = false,
  });

  @override
  Widget build(BuildContext context) {
    // Get provider reference
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Customers",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: Consumer<SalesManagerMainProvider>(
        builder: (context, customerProvider, child) {
          // Get the right list based on search status and user type
          final customerList = isSalesExecutive
              ? (customerProvider.isSearching
              ? customerProvider.filteredCustomerListForExecutive
              : customerProvider.customerListForExecutive)
              : (customerProvider.isSearching
              ? customerProvider.filteredCustomerListForSalesMen
              : customerProvider.customerListForSalesMen);

          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: SearchBar_Widget(
                    label: "Search Customer",
                    textColor: grey5454,
                    iconColor: grey5454,
                    controller: searchController,
                    onChanged: (value) {
                      customerProvider.searchCustomers(value);
                    },
                    suffixIcon: customerProvider.isSearching
                        ? IconButton(
                      icon: Icon(Icons.clear, color: grey5454),
                      onPressed: () {
                        searchController.clear();
                        customerProvider.searchCustomers('');
                      },
                    )
                        : null,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: customerList.isEmpty
                      ? Center(
                      child: Text(
                          customerProvider.isSearching
                              ? "No search results found"
                              : "No Customers Found for this ${isSalesExecutive ? 'Executive' : 'Salesman'}",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)
                      )
                  )
                      : ListView.builder(
                    shrinkWrap: true,
                    itemCount: customerList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final customerItem = customerList[index];
                      return InkWell(
                        onTap: (){
                          customerProvider.getCustomerFollowUps(customerItem.customerId,isSalesExecutive,);
                          callNext( ActiveCustomerDetailsForRoute(customerData: customerItem,), context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Container(
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                child: CustomerCardWidget(
                                  showContactButtons: true,
                                  items: customerItem,
                                  isSalesExecutive: isSalesExecutive,
                                ),
                              )
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}






class CustomerCardWidget extends StatelessWidget {
  CustomerCardWidget({
    super.key,
    this.items,
    this.showContactButtons,
    this.showCustomerId = true,
    this.isSalesExecutive = false,
  });
  final CustomerModel? items;
  final bool? showContactButtons;
  final bool showCustomerId;
  final bool isSalesExecutive;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(builder: (context48, value, child) {
      return Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 60,
                      width: width / 5.5,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        color: blue8ED0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: isSalesExecutive ?
                            (items!.routeNumber.isNotEmpty ? 'Room' : 'Floor') :
                            (items!.roomNumber.isNotEmpty ? 'Room' : 'Floor'),
                            fontSize: font14,
                            color: whiteFFFF,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: isSalesExecutive ?
                            (items!.roomNumber.isNotEmpty ? items!.roomNumber.toString() : items!.floor.toString()) :
                            (items!.roomNumber.isNotEmpty ? items!.roomNumber.toString() : items!.floor.toString()),
                            fontSize: 20,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: -2,
                      left: 20,
                      right: 20,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(2),
                            bottomRight: Radius.circular(2)),
                        child: Container(
                          height: 4,
                          width: 15,
                          decoration: const BoxDecoration(
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Stack(
                  children: [
                    Container(
                      height: 28,
                      width: width / 5.5,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                        color: blue8ED0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/icons/water_bottle.png",
                            scale: 3.5,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: isSalesExecutive ?
                            (items!.enquiryStatus=="SAVED" ? items!.requiredBottles.toString() : items!.dsrBottles.toString()) :
                            (items!.enquiryStatus=="SAVED" ? items!.requiredBottles.toString() : items!.dsrBottles.toString()),
                            fontSize: font16,
                            color: whiteFFFF,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: -2,
                      left: 15,
                      right: 15,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(2),
                            topRight: Radius.circular(2)),
                        child: Container(
                          height: 4,
                          width: 20,
                          decoration: const BoxDecoration(
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(
              width: 14,
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(125, 244, 244, 245),
                    ),
                    padding:
                    const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                            text: items!.customerName,
                            color: black0000,
                            fontweight: wt500,
                            fontSize: font13),
                        sizedBoxHT5,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: items!.customerPhone,
                                  fontSize: font13,
                                  color: grey5A5A,
                                ),
                                isSalesExecutive ?
                                (items!.enquiryStatus=="SALE" ?
                                Text_Widget(
                                  text: items!.customerId,
                                  fontSize: font13,
                                  color: grey5A5A,
                                ) : const SizedBox()) :
                                (items!.enquiryStatus=="SALE" ?
                                Text_Widget(
                                  text: items!.customerId,
                                  fontSize: font13,
                                  color: grey5A5A,
                                ) : const SizedBox()),
                              ],
                            ),
                            Column(
                              children: [
                                showContactButtons == true
                                    ? SizedBox()
                                    : SizedBox(),
                              ],
                            ),
                            Text_Widget(
                              text: isSalesExecutive ?
                              "${items!.customerPrice.toStringAsFixed(1)} AED" :
                              "${items!.customerPrice.toStringAsFixed(1)} AED",
                              fontSize: 13.5,
                              fontweight: wt600,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 13,
                  ),
                  FittedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 14,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: items!.buildingNumber,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        isSalesExecutive ?
                        (items!.floor.isNotEmpty ?
                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/icons/stacks.png",
                                scale: 4,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: items!.floor.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ) : const SizedBox.shrink()) :
                        (items!.floor.isNotEmpty ?
                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/icons/stacks.png",
                                scale: 4,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: items!.floor.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ) : const SizedBox.shrink()),
                        const SizedBox(width: 10,),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Text_Widget(
                                text: 'Route',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: items!.routeNumber,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}


