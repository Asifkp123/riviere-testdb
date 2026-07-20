import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/pendingTaskProviderNew.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../modalClass/customerSearch.dart';
import '../../views/AdvancedSearch.dart';
import '../../views/ExistingCustomer_Details.dart';
import '../../views/activities_custom_tab_care_web.dart';
import '../../views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import '../../views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';
import '../../views/pendingTaskNewSctructure/pending_tasks_new_dashboard.dart';
import '../../views/active_customers_screen.dart';
import '../../views/callLoggs/call_loggs.dart';
import '../../views/serviceAgrementScreen/service_agremen_screen.dart';
import '../../Widgets/showDialogs/addNewCustomer.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Providers/ServiceAgrementProvider.dart';
import '../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../add_customer.dart';
import 'navigation_row_widget.dart';

class appbarWithblue extends StatelessWidget {
  String from;

   appbarWithblue({super.key,required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context,carePro,child) {
        return Container(
          width: width / 1,
          // height: height / 10,
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20)),
              // color: blue3F9D,
              color: Color(0xFF122CB1),
              image:  DecorationImage(
                image:  AssetImage("assets/web/waterImageAppBar.png"),
                fit: BoxFit.fill,
              )),
          child:

          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: Column(

              children: [
                from == "Customer Care" ?

                  const NavigationRowWidget(
                    from: "home",
                  backgroundColor: Colors.transparent,
                  selectedItemColor: Colors.yellow,
                  unselectedItemColor: Colors.white,
                  textColor: Colors.white,
                  brandName: "Custom App",
                  selectedPage: "Activities",
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  brandSpacing: 50,
                )

                :
                SizedBox(height: height / 20,),

                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: violet3F9D.withGreen(80),
                        child: const Center(
                            child: Icon(
                          Icons.arrow_back_ios,
                          color: whiteFFFF,
                          size: 25,
                        )),
                      ),
                    ),
                    sizedBoxWT15,
                    Consumer4<CustomerCareWebMainProvider, ActivityLogsProvider, CustomerDetailsProvider,SalesExecutiveProvider>(
                        builder: (context1, carePro, activityLogPro, customerPro,salesExePro, value) {
                        return Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children:
                              carePro.recentSearches.asMap().entries.map((entry) {
                            int index = entry.key;
                            CustomerSearch customer = entry.value;

                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Container(
                                width: width / 5,
                                height: height / 15,
                                decoration:  BoxDecoration(
                                    // color: blue8ED0,
                                    color: index == 0 ? const Color(0xffDBF3FF):clFFFFFF,
                                    borderRadius: const BorderRadius.only(
                                        bottomRight: Radius.circular(15),
                                        topLeft: Radius.circular(15)
                                    )
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () async {
                                      print(' KEMKRNFRJRNF ');

                                    var  customers  = (await carePro.fetchCustomerDetailsNewStructure(customer.customerCode??customer.custId,context))!;
                                      salesExePro.weeklyAverageConsumption(customers.first['CUSTOMER_ID'].toString());
                                      // if (carePro.customers  != null) {
                                      //   String? region = carePro.customers .first['REGION']; // Use first customer's region
                                      //   String? cusID = carePro.customers .first['CUSTOMER_ID'];
                                      //   carePro.getAllProducts(region);
                                      //
                                      //   activityLogPro.applyInitalActivityLogs("");
                                      //   activityLogPro.fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
                                      //   activityLogPro.getUserName();
                                      //   carePro.getGreetingMessage();
                                      //
                                      //   callNextReplacement(
                                      //     ExistingCustomer_Details(
                                      //       customer: activityLogPro.selectedCustomerID,
                                      //       region: activityLogPro.selectedCustomerRegion,
                                      //       customers:carePro.customers  ,
                                      //
                                      //     ),
                                      //     context,
                                      //   );
                                      // }
                                      if (carePro.customers != null) {
                                        String? customerStatus = customers.first['CUSTOMER_STATUS']?.toString() ?? '-';

                                        String? region = customers.first['REGION']?.toString() ?? '-';
                                        String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';
                                        String? routeID = (customers.first['ROUTE_ID'] != null &&
                                            customers.first['ROUTE_ID'].toString().isNotEmpty)
                                            ? customers.first['ROUTE_ID'].toString()
                                            : customers.first['ROUTE_NUMBER']?.toString() ?? '-';                                    String? routNumber = customers.first['ROUTE_NUMBER']?.toString() ?? '-';
                                        String? customerPrice = customers.first['CUSTOMER_PRICE']?.toString() ?? '-';
                                        // String? customerDsrBottles = customers.first['DSR_BOTTLES']?.toString() ?? '-';
                                        int? dstBottles = customers.first['DSR_BOTTLES'] ?? '0';

                                        // String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';
                                        // showLoadingDialog(context);

                                        await  carePro.setCustomerID(
                                          customerStatus,
                                          cusID,
                                          context,
                                          (region.isNotEmpty ? region ?? '-' : '-'),
                                          (routeID.isNotEmpty ? routeID ?? '-' : '-'),
                                          (routNumber.isNotEmpty ?routNumber ?? '-' : '-'),
                                          (customerPrice.isNotEmpty ?customerPrice ?? '-' : '-'),
                                          (dstBottles != null ?dstBottles ?? 0 : 0),

                                        );
                                        carePro.messageSavedBool= false;


                                        print("Customer ID set: ${activityLogPro.selectedCustomerID}");
                                        // carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
                                        carePro.fetchLast3ConsumptionHistory(activityLogPro.selectedCustomerID);
                                        carePro.fetchAllConsumptionHistory(activityLogPro.selectedCustomerID);
                                        carePro.getAllProducts(region,customerPrice);
                                        carePro.getCoupenProducts(region);
                                        activityLogPro.applyInitalActivityLogs("");
                                        activityLogPro.fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
                                        activityLogPro.getUserName();
                                        // Safely fetch pet bottles & accessories using customer's actual region
                                        String activeRegion = (region != null && region != '-' && region.isNotEmpty)
                                            ? region
                                            : (carePro.regionList.isNotEmpty ? carePro.regionList.first.regionName : 'Dubai');
                                        salesExePro.fetchPetBottlesAndAccessories(activeRegion);

                                        await customerPro.loadInHandProductData(activityLogPro.selectedCustomerID);
                                        print("Navigating to ExistingCustomer_Details");
                                        print(activityLogPro.selectedCustomerRegion);
                                        finish(context);

                                        callNext(
                                          ExistingCustomer_Details(
                                                  customer: activityLogPro.selectedCustomerID,
                                                  region: activityLogPro.selectedCustomerRegion,
                                            customers: customers,
                                            from: "Customer Care",
                                          ),
                                          context,
                                        );
                                      }

                                      print(carePro.customers.toString()+' FLERKFMKERJFNER ');
                                      // showCustomerDetailsDialog(context, customer);
                                      // Dialog code moved outside of this callback
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Flexible(
                                                flex: 4,
                                                child: CircleAvatar(
                                                  radius: 15,
                                                  backgroundColor: blue3F9D,
                                                  child: Center(
                                                      child: Icon(
                                                        Icons.person_outline_outlined,
                                                        color: whiteFFFF,
                                                        size: 20,
                                                      )
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT5,
                                              Expanded(
                                                child: SizedBox(
                                                  width: (width / 5) - 70,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Text_Widget(
                                                        text: customer.customerPhone,
                                                        fontSize: font12,
                                                        fontweight: wt500,
                                                        color: cl000000,
                                                      ),

                                                      Text_Widget(
                                                        text: "${customer.customerName}, ${customer.customerRegion}, ${customer.customerLocation}",
                                                        fontSize: font8,
                                                        fontweight: wt400,
                                                        color: cl000000,
                                                        textOverflow: TextOverflow.ellipsis,
                                                        maxLine: 1, // ✅ correct param
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )                                            ],
                                          ),
                                          Center(
                                            child: GestureDetector(
                                              onTap: () {
                                                carePro.removeRecentSearch(index);
                                              },
                                              child: const CircleAvatar(
                                                backgroundColor: whiteFFFF,
                                                radius: 11.5,
                                                child: Icon(
                                                  Icons.close,
                                                  color: redF1818,
                                                  size: 15,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                            ),
                          ),
                        );
                      }
                    ),
                    sizedBoxWT15,
                  ],
                ),
                SizedBox(height: 16,)
              ],
            ),
          )
        );
      }
    );
  }

}
void showCustomerDetailsDialog(BuildContext context, CustomerSearch customer) {
  showGeneralDialog(
    barrierLabel: "Label",
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.1),
    transitionDuration: const Duration(milliseconds: 700),
    context: context,
    pageBuilder: (context, anim1, anim2) {
      return Padding(
        padding: const EdgeInsets.only(right: 385, bottom: 493),
        child: Align(
          alignment: Alignment.topCenter,
          child: AlertDialog(
            backgroundColor: whiteEEEE,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Customer Name
                Row(
                  children: [
                    const Icon(
                        Icons.person_pin,
                      color: black1111,
                      size: 20,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: customer.customerName,
                      fontSize: font10,
                      fontweight: wt500,
                      color: black1111,
                    ),
                  ],
                ),
                sizedBoxHT5,
                // Customer ID and Phone
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.person_pin_sharp,
                          color: black1111,
                          size: 20,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: customer.custId,
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.phone_outlined,
                          color: black1111,
                          size: 20,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: customer.customerPhone,
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT5,
                // Region and Delivery Day
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.location_city,
                          color: black1111,
                          size: 20,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: customer.customerRegion,
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: black1111,
                          size: 20,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: customer.deliveryDay[0],
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT5,
                // Location
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: black1111,
                      size: 20,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: customer.customerLocation,
                      fontSize: font10,
                      fontweight: wt500,
                      color: black1111,
                    ),
                  ],
                ),
                sizedBoxHT5,
                // Building Name and Number
                Row(
                  children: [
                    const Icon(
                      Icons.location_city,
                      color: black1111,
                      size: 20,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: "${customer.buildingName} - ${customer.buildingNumber}",
                      fontSize: font10,
                      fontweight: wt500,
                      color: black1111,
                    ),
                  ],
                ),
                sizedBoxHT5,
                // Route Number, Floor, and Room
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.roundabout_left,
                          color: black1111,
                          size: 20,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: customer.routeNumber,
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.stairs,
                          color: black1111,
                          size: 20,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: customer.floorNumber,
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.meeting_room,
                          color: black1111,
                          size: 20,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: customer.roomNumber,
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -1),
          end: const Offset(0, 0),
        ).animate(anim1),
        child: child,
      );
    },
  );
}

class SelectableActionRow extends StatefulWidget {
  @override
  _SelectableActionRowState createState() => _SelectableActionRowState();
}

class _SelectableActionRowState extends State<SelectableActionRow> {
  int _selectedIndex = 0; // Default to Call selected (index 0)

  final List<Map<String, dynamic>> _actions = [
    {
      'iconAsset': 'assets/web/icons/laptop-phone-sync.png', // Replace with your asset path
      'label': 'Call',
    },
    {
      'iconAsset': 'assets/web/icons/wati.png', // Replace with your asset path
      'label': 'WhatsApp',
    },
    {
      'iconAsset': 'assets/web/icons/mail.png', // Replace with your asset path
      'label': 'Mail',
    },
    {
      'iconAsset': 'assets/web/icons/laptop-phone-sync.png', // Replace with your asset path
      'label': 'App',
    },
    {
      'iconAsset': 'assets/web/icons/basil_other.png', // Replace with your asset path (e.g., ellipsis icon)
      'label': 'Other',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(_actions.length, (index) {
        final action = _actions[index];
        final isSelected = _selectedIndex == index;
        final color = isSelected ? Colors.blue : Colors.grey;

        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedIndex = index;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  action['iconAsset'],
                  width: 20,
                  height: 20,
                  color: color,
                ),
                const SizedBox(width: 8),
                Text(
                  action['label'],
                  style: TextStyle(
                    color: color,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

