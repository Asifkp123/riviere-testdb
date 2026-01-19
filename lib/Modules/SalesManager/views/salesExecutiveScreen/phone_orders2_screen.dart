import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/views/homeScreen/views/phoneOrderScreen/advancedCreatePhoneOrderScreen.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import 'create_phone_order.dart';

class PhoneOrders2Screen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRouteNumber;
  String fromWhere;
  String userDesignation;
   PhoneOrders2Screen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.fromWhere,required this.userDesignation,required this.userRouteNumber});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Phone Orders'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                SizedBox(
                  height: height / 6,
                ),
                Center(
                    child: Image.asset(
                  "assets/images/OBJECTS.png",
                  scale: 5,
                )),
                sizedBoxHT15,
                Consumer<SalesManagerMainProvider>(
                    builder: (context12,salesManPro,child) {
                    return Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            controller: salesManPro.searchControllerSalesMan,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(bottom: 11),
                              filled: true,
                              fillColor: whiteFFFF,
                              hintText: "Mobile Number or Customer ID",
                              hintStyle: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                    fontSize: font14,
                                    fontWeight: wt400,
                                    color: grey5454),
                              ),
                              prefixIcon: const Icon(
                                Icons.search,
                                color: grey9B9B,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        InkWell(
                          onTap: () {
                            if(salesManPro.searchControllerSalesMan.text.isNotEmpty){
                              salesManPro.searchPhoneOrCustomerIdForDetailsforSalesmgr(userRouteNumber,addedById,salesManPro.searchControllerSalesMan.text).then((customerDetailsModel) {
                                if (customerDetailsModel != null) {
                                  callNext(CreatePhoneOrderExecutive(customerType:customerDetailsModel.customerId, customerData: customerDetailsModel ,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: fromWhere, userDesignation: userDesignation,addedRegion: userRouteNumber,), context);
                                  // callNextReplacement(PhoneOrderScreen2(customerType:customerDetailsModel.customerId, customerData: customerDetailsModel ,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: fromWhere, userDesignation: userDesignation,), context);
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
                          child: Container(
                            width: 50,
                            height: 50,
                            //   padding: EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              color: blue2C3F,
                            ),
                            child: Center(
                                child: Icon(
                              Icons.search,
                              color: whiteFFFF,
                            )),
                          ),
                        )
                      ],
                    );
                  }
                ),
                sizedBoxHT40,
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AdvancedCreatePhoneOrderScreen(addedById: '', addedByName: '', addedByPhone: '', fromWhere: '', userDesignation: '',),
                        ));
                  },
                  child: Container(
                    width: 105,
                    child: Column(
                      children: [
                        const Text_Widget(
                          text: "Advanced Search",
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: grey5454,
                        ),
                        Container(
                          height: 1,
                          color: grey5454,
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
