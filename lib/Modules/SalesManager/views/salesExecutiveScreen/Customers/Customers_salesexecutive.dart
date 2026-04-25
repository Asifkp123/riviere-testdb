import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/modelsScreen/percentage_Model.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/CustomersTab.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/CustomerNotReachable.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/Customer_Refused.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/Customtabbarforexecutive.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/customerCardWidget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../controllers/salesExecutiveScreenController.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../modalClass/modalClass.dart';
import '../../Routes/homeScreen/active_customer_details_for_route.dart';

class Customers_salesexecutive extends StatelessWidget {
  String addedByName;
  String region;
  String staffId;

  Customers_salesexecutive(
      {super.key, required this.addedByName, required this.region,required this.staffId});

  @override
  Widget build(BuildContext context) {
    // Get provider reference
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Referrals",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: SafeArea(
        child: Consumer<SalesManagerMainProvider>(
          builder: (context, customerProvider, child) {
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
                        customerProvider.searchCustomersForExecutive(value);
                      },
                      suffixIcon: customerProvider.isSearchingForExecutive
                          ? IconButton(
                        icon: Icon(Icons.clear, color: grey5454),
                        onPressed: () {
                          searchController.clear();
                          customerProvider.searchCustomersForExecutive('');
                        },
                      )
                          : null,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: customerProvider.filteredCustomerListForExecutiveCurtomer.isEmpty
                        ? Center(
                      child: Text(
                        "No Data Found",
                        style: TextStyle(
                          color: grey5454,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                        :
                  ListView.builder(
                      shrinkWrap: true,
                      itemCount: provider.filteredCustomerListForExecutiveCurtomer.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final customerItem = provider.filteredCustomerListForExecutiveCurtomer[index];
                        return InkWell(
                          onTap: (){
                            // customerProvider.getCustomerFollowUps(customerItem.customerId,isSalesExecutive,);
                            callNext( CustomerDetailsForExecutive(customerData: customerItem,), context);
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
      ),
    );
  }




  //
  // Widget getContentForSelectedCategory(
  //     String category,
  //     BuildContext context,
  //     String region,
  //     String addedByName,
  //     ) {
  //   final phoneOrderProvider = Provider.of<SalesmanProvider_SalesManager>(context);
  //   final custPro = Provider.of<SalesExecutiveScreenProvider>(context);
  //
  //   switch (category) {
  //     case "My Referrals":
  //       print("Rendering My Referrals widget");
  //       phoneOrderProvider.getCustomersDetailsReferralsSalesManager(
  //         region,
  //         addedByName,
  //         'salesexecutive',
  //       );
  //
  //       return ListView.builder(
  //         itemCount: phoneOrderProvider.customersRefferalListSalesManager.length,
  //         shrinkWrap: true,
  //         physics: const NeverScrollableScrollPhysics(),
  //         itemBuilder: (context, index) {
  //           // Convert CustomerDetailsSalesManager to EnquiryModel using the factory
  //           EnquiryModel enquiryModel = EnquiryModel.convertToEnquiryModel(
  //               phoneOrderProvider.customersRefferalListSalesManager[index]
  //           );
  //
  //           return Customer_Refused(
  //             customerData: enquiryModel, customerregion: region,// Pass the converted EnquiryModel
  //             onTap: () {
  //               print("Tapped referral at index $index");
  //             },
  //           );
  //         },
  //       );
  //
  //     case "Inactive":
  //       return CustomerNotReachable(
  //         onTap: () {
  //           print("Inactive function triggered!");
  //         },
  //       );
  //
  //     default:
  //       phoneOrderProvider.getCustomersDetailsReferralsSalesManager(
  //         region,
  //         addedByName,
  //         'salesexecutive',
  //       );
  //       return const Center(child: Text("Please select a category."));
  //   }
  // }


}




class CustomerCardWidget extends StatelessWidget {

  CustomerCardWidget({
    super.key,
    this.items,
    this.showContactButtons,
  });
  final CustomerModel? items;
  final bool? showContactButtons;

  @override
  Widget build(BuildContext context) {
    final enquiry = items ?? EnquiryModel.dummy();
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
                // Container(
                //   padding: const EdgeInsets.symmetric(
                //       horizontal: 8, vertical: 5),
                //   decoration: BoxDecoration(
                //     color: blueF3FF,
                //     borderRadius: BorderRadius.circular(20),
                //   ),
                //   child: Row(
                //     children: [
                //       const Icon(
                //         Icons.person_2_outlined,
                //         color: blue3F9D,
                //         size: 12,
                //       ),
                //       Padding(
                //         padding: const EdgeInsets.only(left: 2),
                //         child: Text_Widget(
                //           text:items!.customerCategory,
                //           fontSize: font10,
                //           color: blue3F9D,
                //         ),
                //       )
                //     ],
                //   ),
                // ),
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
                            text:items!.roomNumber.isNotEmpty?
                            'Room':'Floor',
                            fontSize: font14,
                            color: whiteFFFF,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: items!.roomNumber.isNotEmpty?items!.roomNumber.toString():items!.floor.toString(),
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
                            text:items!.dsrBottles.toString(),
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
                    // width: width / 1.44,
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
                                items!.enquiryStatus=="SALE"
                                    ? Text_Widget(
                                  // text: 'dummy',
                                  text: items!.customerId,
                                  fontSize: font13,
                                  color: grey5A5A,
                                )
                                    : const SizedBox(),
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
                              text:"${items!.customerPrice.toStringAsFixed(2)} AED" ,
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

                        items!.floor.isNotEmpty?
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
                        ):const SizedBox.shrink(),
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
