import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/customerRefucedcard.dart';
import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Constants/my_functions.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../Widgets/searchBar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'controller/salesExecutiveHomeScreenProvider.dart';
import 'controller/salesExecutiveProvider.dart';
import 'customerDetails_Screen.dart';

class CustomerReferral_Screen extends StatelessWidget {
  String userId,userName,userPhone,
      region,regionId,fromWhere;
  CustomerReferral_Screen({super.key,required this.userId,required this.userName,required this.userPhone,required this.region,required this.regionId,required this.fromWhere});

  @override

  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return SingleChildScrollView(
      child: Consumer2<SalesExecutiveHomeScreenProvider,SalesExecutiveProvider>(
          builder: (context12, sePro,salesExPro ,child) {
        return Column(
          children: [
            Consumer<SalesExecutiveProvider>(
                builder: (context12, salesExPro, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: SearchBar_Widget(
                    label: 'Search',
                    controller: salesExPro.searchController,
                    onChanged: (text) {
                      salesExPro.searchCustomersList(text);
                    },
                    suffixIcon: salesExPro.isSearching
                        ? IconButton(
                      icon: const Icon(Icons.close, color: blue3F9D),
                      onPressed: () {
                        salesExPro.clearCustomerSearch();
                      },
                    )
                        : null,
                  ),
                );
              }
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  flex: 1,
                  child: Consumer<SalesExecutiveProvider>(
                    builder: (context32,salesExProvider,child) {
                      return  Padding(
                        padding: const EdgeInsets.only(right: 5,left: 10),
                        child: CalendarDateTextFieldWidget(
                          controller:salesExProvider.customerFromDateCt,
                          label:salesExProvider.customerFromDateCt.text.isEmpty?'From Date':'',
                          iconColor: black0000, onPressed: () {
                          salesExProvider.customerFilterDateWise(context,"FROM_DATE","Referral",userId,salesExProvider.selectedRoute,regionId,'salesExecutive');
                        },
                        ),
                      );
                    }
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context02,salesExProv,child) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 5,right: 10),
                          child: CalendarDateTextFieldWidget(
                            controller:salesExProv.customerToDateCt,
                            label:salesExProv.customerToDateCt.text.isEmpty?'To Date':"",
                            iconColor: black0000, onPressed: () {
                            salesExProv.customerFilterDateWise(context,"TO_DATE","Referral",userId,salesExProv.selectedRoute,regionId,'salesExecutive');
                          },
                          ),
                        );
                    }
                  ),
                ),
              ],
            ),
            Consumer2<SalesExecutiveProvider,MainProvider>(
                builder: (context15,salesExPro,mainPro,child) {
                  return
                    salesExPro.isLoadingCustomers?
                    Image.asset(  'assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
                    salesExPro.filterCustomersList.isEmpty?SizedBox(
                      height: height/2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/saleExecutive/emptyCustomerLIst.png",scale: 1.1,),
                          Text_Widget(
                            text: "No customers found",
                            fontSize: font14,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ):
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: salesExPro.filterCustomersList.length,
                      shrinkWrap: true,
                      itemBuilder: (context85, index) {
                        var item=salesExPro.filterCustomersList[index];
                        return InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) {
                                return Center(
                                  child: Image.asset(
                                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                    scale: 4.5,
                                  ),
                                );
                              },
                            );
                            mainPro.toggleDismiss();
                            salesExPro.clearPickUpControllers();
                            salesExPro.getCustomerDetails(item.customerId).then((customerDetailsModel) {
                              if (customerDetailsModel != null) {
                                //close dialog context
                                Navigator.of(context).pop();

                                callNext(CustomerDetailsScreen(data: customerDetailsModel,fromWhere: fromWhere,addedByPhone: userPhone,addedByName: userName,addedById: userId,), context);
                              } else {
                                //close dialog context
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Customer details not found'))
                                );
                              }
                            });
                          },
                          child: HomeContainer_Widget(items: item,),
                        );
                      },
                    );
                }
            ),
          ],
        );
      }),
    );
  }
}



// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:riviere/Modules/Sales%20Executive/customerRefucedcard.dart';
// import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
//
// import '../../Constants/SizedBox.dart';
// import '../../Constants/fontSize.dart';
// import '../../Constants/fontWeights.dart';
// import '../../Constants/myColors.dart';
// import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
// import '../../Widgets/searchBar_Widget.dart';
// import '../../Widgets/textWidget/texts_Widget.dart';
// import 'customerDetails_Screen.dart';
//
// class CustomerRefused_Screen extends StatefulWidget {
//   const CustomerRefused_Screen({super.key});
//
//   @override
//   State<CustomerRefused_Screen> createState() => _CustomerRefused_ScreenState();
// }
//
// class _CustomerRefused_ScreenState extends State<CustomerRefused_Screen> {
//   String selectedCategory = "Customers";
//   String selectedContainer = ""; // Initialize as empty
//   TextEditingController searchController = TextEditingController();
//   bool isSearching = false;
//
//   void onContainerSelected(String container) {
//     setState(() {
//       selectedContainer = container;
//     });
//   }
//
//   void onCategorySelected(String category) {
//     setState(() {
//       selectedCategory = category;
//     });
//   }
//
//   void clearContainer() {
//     setState(() {
//       selectedContainer = "";
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
//             child: SearchBar_Widget(
//               label: 'Search',
//               controller: searchController,
//               containerWidget: selectedContainer.isNotEmpty
//                   ? Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                     decoration: BoxDecoration(
//                       color: blueF3FF,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text_Widget(
//                       text: selectedContainer,
//                       fontSize: font14,
//                       fontweight: wt400,
//                       color: blue3F9D,
//                     ),
//                   ),
//
//                   IconButton(
//                     icon: Icon(Icons.close, color: blue3F9D),
//                     onPressed: () {
//                       clearContainer();
//                       searchController.clear();
//                     },
//                     constraints: BoxConstraints(),
//                     padding: EdgeInsets.zero,
//                   ),
//                 ],
//               )
//                   : null,
//               onChanged: (value) {
//               },
//               suffixIcon: searchController.text.isNotEmpty
//                   ? IconButton(
//                 icon: const Icon(Icons.close, color: blue3F9D),
//                 onPressed: () {
//                   searchController.clear();
//                 },
//               )
//                   : null,
//             ),
//           ),
//
//           // Only show these containers if no container is selected in the search bar
//           if (selectedContainer.isEmpty)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8,),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () => onContainerSelected('Customer'),
//                       child: Container(
//                         padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: blueF3FF,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text_Widget(
//                           text: 'Customer',
//                           fontSize: font14,
//                           fontweight: wt400,
//                           color: blue3F9D,
//                         ),
//                       ),
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () => onContainerSelected('Building'),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: blueF3FF,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text_Widget(
//                           text: 'Building',
//                           fontSize: font14,
//                           fontweight: wt400,
//                           color: blue3F9D,
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.only(left: 12, top: 2),
//                   height: height / 17.5,
//                   width: width / 2.2,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     color: whiteFFFF,
//                   ),
//                   child: CalendarTextfield_Widget(
//                     label: 'From Date',
//                     iconColor: black0000,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.only(left: 12, top: 2),
//                   height: height / 17.5,
//                   width: width / 2.2,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     color: whiteFFFF,
//                   ),
//                   child: CalendarTextfield_WidgetToDate(
//                     label: 'To Date',
//                     iconColor: black0000,
//                   ),
//                 )
//               ],
//             ),
//           ),
//           ListView.builder(
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: 3,
//               shrinkWrap: true,
//               itemBuilder: (context, index) {
//                 return InkWell(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => CustomerDetailsScreen()),
//                       );
//                     },
//                     child: Customerrefucedcard());
//               }),
//         ],
//       ),
//     );
//   }
// }
