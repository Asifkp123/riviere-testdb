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

import '../../../../../../Constants/my_functions.dart';
import '../../../../../Driver/Provider/authProviderForDriver.dart';
import '../../../../controllers/authProviderForSalesMan.dart';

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
                  SizedBox(
                    height: 45,
                    child: Row(
                      children: [
                        Expanded(
                          child: Consumer<SalesManProvider>(
                              builder: (context12,salesManPro,child) {
                              return SizedBox(
                                height: 45,
                                child: TextFormField(
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    // LengthLimitingTextInputFormatter(10),
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  controller: salesManPro.searchPhoneOrderCt,
                                  decoration: InputDecoration(
                                    hintText: "Search Mobile Number",
                                    hintStyle: const TextStyle(color: grey5454,fontSize: 14),
                                    filled: true,
                                    fillColor: whiteFFFF,
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 15.0),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14.0),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              );
                            }
                          ),
                        ),
                        sizedBoxWT10,
                        Consumer3<SalesManProvider,AuthProviderForSalesMan,AuthProviderForDriver>(
                          builder: (context12,salesManPro,authPro,authProDriver,child) {
                            return FloatingActionButton(
                              onPressed: () async {
        
                                final prefs = await SharedPreferences.getInstance();
                                String? regionId =  prefs.getString('regionId');
        
                                // String regionId="";
                                // if(fromWhere!="DRIVER"){
                                //   regionId=authPro.staffRegionId;
                                // }else{
                                //   regionId=authProDriver.driverRegionId;
                                // }
                                if(salesManPro.searchPhoneOrderCt.text.isNotEmpty){
                                  salesManPro.searchPhoneOrCustomerIdForDetails(fromWhere,userRouteNumber,regionId!,salesManPro.searchPhoneOrderCt.text).then((customerDetailsModel) {
                                    if (customerDetailsModel != null) {
                                      salesManPro.clearPhoneOrderProductSelection();
                                      salesManPro.getAllProductsForPhoneOrder(customerDetailsModel.region);
                                      salesManPro.fetchCouponsByRegion(addedById);
                                      salesManPro.selectNearestTimeSlot();
                                      salesManPro.setTodayDate();
                                      callNextReplacement(PhoneOrderScreen2(customerType:customerDetailsModel.customerId, customerData: customerDetailsModel ,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: fromWhere, userDesignation: userDesignation,), context);
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('Customer details not found'))
                                      );
                                    }
                                  });
                                }else{
                                  showSnackbar(context, "Please enter mobile number or customer id");
                                }
        
                              },
                              backgroundColor: blue3F9D,
                              shape: const CircleBorder(),
                              child: const Icon(
                                Icons.search,
                                color: whiteFFFF,
                              ),
                            );
                          }
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 41,
                  ),
                  Consumer<SalesManProvider>(
                    builder: (context32,salesmanPro,child) {
                      return InkWell(
                        onTap: () async {
                          print("ddddddddddddddddddddddddddd");
                          salesmanPro.clearAdvanceSearchControllers();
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
}
