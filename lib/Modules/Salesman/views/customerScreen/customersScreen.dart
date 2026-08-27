import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/customerAddEnquiryScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/customerScreenTabBar.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanEnqiriesList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanFollowUpList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanSalesList.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../Driver/views/homeScreen.dart/homeScreen.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import '../../controllers/customerDetailScreenController.dart';


class CustomersScreen extends StatelessWidget {
  final String userId,userName,userPhone,region,regionId,route,fromWhere;

  CustomersScreen({super.key,required this.userId,required this.userName,required this.userPhone,required this.region,required this.regionId
     ,required this.route,required this.fromWhere,});

  @override
  Widget build(BuildContext context) {
    SalesManProvider salesPro=Provider.of<SalesManProvider>(context,listen: false);
    return SafeArea(
      child: Scaffold(
        appBar: fromWhere == 'DRIVER'
            ? AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leadingWidth: 48,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, color: Colors.black87,size: 20,),
            onPressed: () => finish(context),
          ),
          titleSpacing: 0,
          title: Row(
            children: [
              Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, size: 26, color: Colors.blue),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$userName',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    '$route',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            sizedBoxWT10,
            Consumer<DriverProvider>(
                builder: (context4,value4,child) {
                  return Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          value4.markNotificationsAsRead();
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NotificationScreen_Driver(),
                              ));
                        },
                        child: const Icon(
                          Icons.notifications_outlined,
                          size: 32,
                          color: blue3F9D,
                        ),
                      ),
                      Consumer<DriverProvider>(
                        builder: (context1, value, child) {
                          if (value.unreadCount > 0) {
                            return Positioned(
                              right: 0,
                              top: 0,
                              child: CircleAvatar(
                                radius: 7,
                                backgroundColor: red3B30,
                                child: Center(
                                  child: Text_Widget(
                                    text: value.unreadCount.toString(),
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return SizedBox.shrink();
                          }
                        },
                      ),
                    ],
                  );
                }
            ),
            sizedBoxWT5,
            IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Information_Screen(),
                      ));
                },
                icon: const Icon(
                  Icons.info_outline,
                  color: blue3F9D,
                  size: 28,
                )),
          ],
        )
            : null,
        backgroundColor: whiteF7F7,
        floatingActionButton: Visibility(visible: fromWhere!='BRANCH_MANAGER',
          child: Consumer<SalesManProvider>(
              builder: (context2,salesManPro,child) {
              return salesManPro.selectedCategory=="Enquiries"?
                FloatingActionButton(
                onPressed: () async {
                  if (salesManPro.isAddEnquiryLoading) return; // ⛔ prevent multiple clicks

                  salesManPro.setAddEnquiryLoading(true);
                  showLoaderDialog(context);
                  bool showingLoader = true;
                  try {
                    SalesExecutiveProvider provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                    if (provider.selectedRoute.isEmpty) {
                      provider.selectedRoute = route;
                    }
                    salesManPro.checkStockAvailable(route);
                    await provider.clearAddEnquiryControllers();
                    provider.selectedRoute = route; // Always use current screen's route
                    provider.setSalesManEnquiryRoute(route);

                    await Future.wait([
                      provider.fetchPetBottlesAndAccessories(region),
                      provider.fetchLocation(provider.selectedRoute, "$regionId|$region"),
                      provider.fetchBuildings(region, provider.selectedRoute, '', fromLoc: true),
                      provider.fetchSuppliers(),
                      provider.fetchWaterPriceByRegion(regionName: region),
                    ]);

                    if (context.mounted) {
                      hideLoaderDialog(context);
                      showingLoader = false;
                      callNext(
                          CustomerAddEnquiryScreen(
                            userId: userId,
                            userName: userName,
                            userPhone: userPhone,
                            region: region,
                            regionId: regionId,
                            fromWhere: 'NEW',
                            enquiryId: '',
                            route: route,
                            taskId: '',
                          ),
                          context);
                    }
                  } catch (e) {
                    print(e);
                  } finally {
                    if (showingLoader && context.mounted) {
                      hideLoaderDialog(context);
                    }
                    salesManPro.setAddEnquiryLoading(false);
                  }
                },
                backgroundColor: blue3F9D,
                shape: const CircleBorder(),
                child:
                // salesManPro.isAddEnquiryLoading
                //     ? const SizedBox(
                //         height: 20,
                //         width: 20,
                //         child: CircularProgressIndicator(
                //           color: Colors.white,
                //           strokeWidth: 2,
                //         ))
                //     :
                const Icon(
                        Icons.add,
                        color: whiteFFFF,
                        size: 20,
                      ),
              ):const SizedBox.shrink();
            }
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Consumer<CustomerDetailsProvider>(
            builder: (context25,value,child) {
              return Column(
                children: [
                Row(
                  children: [
                    if (kIsWeb)
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    Expanded(
                      child: Consumer<SalesExecutiveProvider>(
                        builder: (context54,salesExPro,child) {
                          return CustomerScreenTabBar(
                            fromWhere: fromWhere,
                          selectedCategory: salesPro.selectedCategory,
                          onCategorySelected: (category) {
                            SalesExecutiveProvider salesExPro=Provider.of<SalesExecutiveProvider>(context,listen: false);
                            SalesManProvider salesPro=Provider.of<SalesManProvider>(context,listen: false);
                            salesExPro.clearCustomerSearch();
                           salesPro.categorySelection(category);
                           switch(category){
                             case 'Enquiries':
                               salesExPro.clearCalenderVariables();
                               DateTime day = DateTime.now();
                               DateTime firstDate = DateTime(day.year, day.month, day.day);
                               DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                               salesExPro.fetchEnquiries(userId,"SAVED",regionId,route,firstDate,endDate);
                               break;
                               case 'Sales':
                                 salesExPro.clearCalenderVariables();
                                 DateTime day = DateTime.now();
                                 DateTime firstDate = DateTime(day.year, day.month, day.day);
                                 DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                 salesExPro.fetchEnquiries(userId,"SALE",regionId,route,firstDate,endDate);
                               break;
                               case 'Follow-Up':
                                 salesExPro.clearCalenderVariables();

                                 // final todayStart = DateTime(now.year, now.month, now.day); // Today at 12:00 AM
                                 // final tomorrowEnd = DateTime(now.year, now.month, now.day + 1, 23, 59, 59);


                                 DateTime day = DateTime.now();
                                 DateTime firstDate = DateTime(day.year, day.month, day.day);
                                 DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                 salesExPro.fetchEnquiries(userId,"FOLLOW_UP",regionId,route,firstDate,endDate);
                               break;
                             case 'Cancelled':
                               salesExPro.clearCalenderVariables();
                               DateTime day = DateTime.now();
                               DateTime firstDate = DateTime(day.year, day.month, day.day);
                               DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                               salesExPro.fetchEnquiries(userId,"SAVED",regionId,route,firstDate,endDate);
                               break;
                               default:
                                 salesExPro.clearCalenderVariables();
                               break;

                           }
                          },
                          CustomerCount: salesExPro.searchAllCustomersList.length,
                          EnqiriesCount: salesExPro.filterEnquiriesList.where((e) => e.orderStatus != "CANCEL").length,
                          SalesCount: salesExPro.filterEnquiriesList.where((e) => e.orderStatus != "CANCEL").length,
                          Follow_UpCount: salesExPro.filterEnquiriesList.where((e) => e.orderStatus != "CANCEL").length +
                              salesExPro.followedUpEnquiriesList.where((e) => e.orderStatus != "CANCEL").length,
                          CancelledCount: salesExPro.filterEnquiriesList.where((e) => e.orderStatus == "CANCEL").length,);
                        }
                      ),
                    ),
                  ],
                ),

                  sizedBoxHT10,
                  Expanded(
                      child: Consumer<SalesManProvider>(
                          builder: (context54,salesPro,child) {
                          return getContentForSelectedCategory(salesPro.selectedCategory,region,regionId,route,userId,userName,userPhone,fromWhere);
                        }
                      )),
                ],
              );
            }
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(
      String category,
      String region,
      String regionId,
      String route,
      String userId,
      String userName,
      String userPhone,
      String fromWhere, // 👈 new parameter
      ) {
    switch (category) {
      case "Customers":
      // // 👇 Hide Customers tab content for BRANCH_MANAGER
      //   if (fromWhere == 'BRANCH_MANAGER') {
      //     return const SizedBox.shrink();
      //   }
        return SalesmanCustomersList(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          region: region,
          regionId: regionId,
          route: route,
          fromWhere: fromWhere,
        );
      case "Enquiries":
          return SalesmanEnquiriesList(
            userId: userId,
            userName: userName,
            userPhone: userPhone,
            region: region,
            regionId: regionId,
            fromLogin: fromWhere,
          );
        case "Cancelled":
          return SalesmanEnquiriesList(
            userId: userId,
            userName: userName,
            userPhone: userPhone,
            region: region,
            regionId: regionId,
            fromLogin: fromWhere,
            isCancelled: true,
          );
      case "Sales":
        return SalesmanSalesList(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          region: region,
          regionId: regionId,
        );
      case "Follow-Up":
        return SalesmanFollowupList(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          region: region,
          regionId: regionId,
          route: route,
          fromWhere: fromWhere,
        );
      default:
      // 👇 Default also respects the condition
        if (fromWhere == 'BRANCH_MANAGER') {
          return const SizedBox.shrink();
        }
        return SalesmanCustomersList(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          region: region,
          regionId: regionId,
          route: route,
          fromWhere: fromWhere,
        );
    }
  }

}

void showLoaderDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black38,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Padding(
          padding: EdgeInsets.all(20.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 20),
              Text(
                "Loading...",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void hideLoaderDialog(BuildContext context) {
  Navigator.of(context, rootNavigator: true).pop();
}
