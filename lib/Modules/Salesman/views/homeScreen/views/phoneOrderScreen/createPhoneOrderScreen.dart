import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/advancedCreatePhoneOrderScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../Driver/Provider/authProviderForDriver.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../controllers/authProviderForSalesMan.dart';
import '../../../customerScreen/widgets/SalesmanOrdersCard.dart';

class CreatePhoneOrderScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRouteNumber;
  String fromWhere;
  String userDesignation;
  CreatePhoneOrderScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.userRouteNumber,required this.fromWhere,required this.userDesignation});

  @override
  Widget build(BuildContext context) {
    print("edwwwwwwwwwwwwwwwwwwwww");
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(
                context,
              );
            },
            icon: const Icon(Icons.keyboard_arrow_left)),
        title: const Text_Widget(
          text: 'Create Phone Order',
          fontSize: 15,
          fontweight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/searchScreenBg.png"),
                  const SizedBox(
                    height: 51,
                  ),
                  Consumer<SalesManProvider>(
                      builder: (context132,salesManProoo,child) {
                        return SizedBox(
                          height: 45,
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  final CountryCode? code = await FlCountryCodePicker().showPicker(context: context132);
                                  if (code != null) {
                                    salesManProoo.setSearchCountryCode(code.dialCode.toString());
                                  }
                                },
                                child: Container(
                                  height: 45,
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14.0),
                                    color: whiteFFFF,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        salesManProoo.searchCountryCode ?? '+971',
                                        style: const TextStyle(color: black0000, fontSize: 14),
                                      ),
                                      const Icon(Icons.arrow_drop_down, color: grey5454),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                child: Consumer<SalesManProvider>(
                                    builder: (context12,salesManPro,child) {
                                      return SizedBox(
                                        height: 45,
                                        child: TextFormField(
                                          controller: salesManPro.searchPhoneOrderCt,
                                          decoration: InputDecoration(
                                            hintText: "Mobile Number or Customer Code",
                                            hintStyle: const TextStyle(color: grey5454, fontSize: 11.5),
                                            filled: true,
                                            fillColor: whiteFFFF,
                                            contentPadding: const EdgeInsets.symmetric(horizontal: 15.0),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(14.0),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                        ),
                                        // child: TextFormField(
                                        //   keyboardType: TextInputType.number,
                                        //   inputFormatters: [
                                        //     // LengthLimitingTextInputFormatter(10),
                                        //     FilteringTextInputFormatter.digitsOnly
                                        //   ],
                                        //   controller: salesManPro.searchPhoneOrderCt,
                                        //   decoration: InputDecoration(
                                        //     hintText: "Search Mobile Number",
                                        //     hintStyle: const TextStyle(color: grey5454,fontSize: 14),
                                        //     filled: true,
                                        //     fillColor: whiteFFFF,
                                        //     contentPadding: const EdgeInsets.symmetric(horizontal: 15.0),
                                        //     border: OutlineInputBorder(
                                        //       borderRadius: BorderRadius.circular(14.0),
                                        //       borderSide: BorderSide.none,
                                        //     ),
                                        //   ),
                                        // ),
                                      );
                                    }
                                ),
                              ),
                            sizedBoxWT10,
                            Consumer3<SalesManProvider,AuthProviderForSalesMan,AuthProviderForDriver>(
                              builder: (context12,salesManPro,authPro,authProDriver,child) {
                                return FloatingActionButton(
                                  // onPressed: () async {
                                  //
                                  //   final prefs = await SharedPreferences.getInstance();
                                  //   String? regionId =  prefs.getString('regionId');
                                  //
                                  //   // String regionId="";
                                  //   // if(fromWhere!="DRIVER"){
                                  //   //   regionId=authPro.staffRegionId;
                                  //   // }else{
                                  //   //   regionId=authProDriver.driverRegionId;
                                  //   // }
                                  //   if(salesManPro.searchPhoneOrderCt.text.isNotEmpty){
                                  //     salesManPro.searchPhoneOrCustomerIdForDetails(fromWhere,userRouteNumber,regionId!,salesManPro.searchPhoneOrderCt.text).then((customerDetailsModel) {
                                  //       if (customerDetailsModel != null) {
                                  //         salesManPro.clearPhoneOrderProductSelection();
                                  //         salesManPro.getAllProductsForPhoneOrder(customerDetailsModel.region);
                                  //         salesManPro.fetchCouponsByRegion(addedById);
                                  //         salesManPro.selectNearestTimeSlot();
                                  //         salesManPro.setTodayDate();
                                  //         callNextReplacement(PhoneOrderScreen2(customerType:customerDetailsModel.customerId, customerData: customerDetailsModel ,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: fromWhere, userDesignation: userDesignation,), context);
                                  //       } else {
                                  //         ScaffoldMessenger.of(context).showSnackBar(
                                  //             const SnackBar(content: Text('Customer details not found'))
                                  //         );
                                  //       }
                                  //     });
                                  //   }else{
                                  //     showSnackbar(context, "Please enter mobile number or customer id");
                                  //   }
                                  //
                                  // },
                                  onPressed: () async {
                                    if (salesManPro.isPhoneOrderSearchLoading) return;
                                    final prefs = await SharedPreferences.getInstance();
                                    String? regionId = prefs.getString('regionId');

                                    if (salesManPro.searchPhoneOrderCt.text.isNotEmpty) {
                                      salesManPro.clearPhoneOrderSearchResultList();
                                      salesManPro.setPhoneOrderSearchLoading(true);
                                      salesManPro
                                          .searchPhoneOrCustomerIdForDetails(
                                          fromWhere, userRouteNumber, regionId!,
                                          salesManPro.searchPhoneOrderCt.text,
                                          addedById: addedById)
                                          .then((customerList) {
                                        salesManPro.setPhoneOrderSearchLoading(false);
                                        if (customerList.isEmpty) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Customer details not found')),
                                          );
                                        } else if (customerList.length == 1) {

                                          _goToCustomerDetails(context, salesManPro, customerList.first);
                                        } else {

                                          salesManPro.setPhoneOrderSearchResultList(customerList);
                                        }
                                      });
                                    } else {
                                      showSnackbar(context, "Please enter mobile number or customer id");
                                    }
                                  },
                                  backgroundColor: blue3F9D,
                                  shape: const CircleBorder(),
                                  child: salesManPro.isPhoneOrderSearchLoading
                                      ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: whiteFFFF,
                                      strokeWidth: 2,
                                    ),
                                  )
                                      : const Icon(
                                    Icons.search,
                                    color: whiteFFFF,
                                  ),
                                );
                              }
                            ),
                          ],
                        ),
                      );
                    }
                  ),
                  const SizedBox(
                    height: 41,
                  ),
                  Consumer<SalesManProvider>(
                    builder: (context, salesmanPro, child) {
                      if (salesmanPro.phoneOrderSearchResultList.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: salesmanPro.phoneOrderSearchResultList.length,
                        itemBuilder: (context, index) {
                          final customer = salesmanPro.phoneOrderSearchResultList[index];
                          return InkWell(
                            onTap: () => _goToCustomerDetails(context, salesmanPro, customer),
                            child: Container(
                              width: MediaQuery.of(context).size.width / 1.08,
                              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: whiteFFFF,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // top row - category badge + arrow
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                        decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Row(
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.symmetric(vertical: 3),
                                              child: Icon(
                                                CupertinoIcons.person,
                                                color: Colors.blue,
                                                size: 13,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                              child: Text_Widget(
                                                text: customer.classification ?? "",
                                                fontSize: font11,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(Icons.arrow_forward_ios, size: 16, color: grey5454),
                                    ],
                                  ),
                                  const SizedBox(height: 10),

                                  // building name and route row
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.corporate_fare_outlined,
                                            color: black0000,
                                            size: 20,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 8),
                                            child: SizedBox(
                                              width: MediaQuery.of(context).size.width * 0.4,
                                              child: Text_Widget(
                                                text: customer.buildingName ?? "",
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.alt_route,
                                            color: black0000,
                                            size: 18,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 4),
                                            child: Text_Widget(
                                              text: customer.route.isNotEmpty ? customer.route : "No Route",
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  // customer name & price row
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.person_outline, color: black0000, size: 20),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 8),
                                            child: SizedBox(
                                              width: MediaQuery.of(context).size.width * 0.4,

                                              child: Text_Widget(
                                                text: customer.customerName ?? "",
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.payments_outlined, color: black0000, size: 18),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 4),
                                            child: Text_Widget(
                                              text: "${customer.customerPrice} AED",
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  Row(
                                    children: [
                                      const Icon(Icons.confirmation_number_outlined, color: black0000, size: 18),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Text_Widget(
                                          text: " ID: ${customer.customerId ?? ""}",
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  // location row
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined, color: black0000, size: 18),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 8),
                                          child: Text_Widget(
                                            text: customer.location ?? "",
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  // phone row
                                  Row(
                                    children: [
                                      const Icon(Icons.phone, color: black0000, size: 18),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Text_Widget(
                                          text: customer.customerPhone ?? "",
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  // service day row
                                  Row(
                                    children: [
                                      const Icon(Icons.calendar_today_outlined, color: black0000, size: 18),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Text_Widget(
                                          text: customer.serviceDay.isNotEmpty
                                              ? customer.serviceDay.map((day) {
                                                  final d = day.toString().trim();
                                                  return d.length > 3 ? d.substring(0, 3) : d;
                                                }).join(", ")
                                              : "No service days",
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  Consumer<SalesManProvider>(
                    builder: (context32,salesmanPro,child) {
                      return InkWell(
                        onTap: () async {
                          print("ddddddddddddddddddddddddddd");
                          salesmanPro.clearAdvanceSearchControllers();
                          salesmanPro.clearPhoneOrderSearchResultList();
                        callNext(AdvancedCreatePhoneOrderScreen(addedById: addedById, addedByName: addedByName, addedByPhone: addedByPhone, fromWhere: fromWhere, userDesignation: userDesignation,), context);
                        },
                        child: SizedBox(
                          width: 200,
                          child: Column(
                            children: [
                               const Text(
                                "Advanced Search",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF545454),
                                  fontFamily: 'Poppins',
                                ),
                                 maxLines: 1,
                              ),
        
                              Container(
                                height: 1,
                                color: grey5454,
                              )
                            ],
                          ),
                        ),
                      );
                    }
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  void _goToCustomerDetails(BuildContext context, SalesManProvider salesManPro,
      CustomerDetailsModel customerDetailsModel) {
    salesManPro.clearPhoneOrderProductSelection();
    salesManPro.getAllProductsForPhoneOrder(customerDetailsModel.region);
    salesManPro.fetchCouponsByRegion(addedById);
    salesManPro.selectNearestTimeSlot();
    salesManPro.setTodayDate();
    callNextReplacement(
      PhoneOrderScreen2(
        customerType: customerDetailsModel.customerId,
        customerData: customerDetailsModel,
        addedByPhone: addedByPhone,
        addedById: addedById,
        addedByName: addedByName,
        fromWhere: fromWhere,
        userDesignation: userDesignation,
      ),
      context,
    );
  }
}

