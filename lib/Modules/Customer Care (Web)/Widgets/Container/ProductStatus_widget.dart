import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/customer_care_coupon_status.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Customerdetails_Viewmore.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ProductStatus_ViewMore.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Salesman/controllers/customerDetailScreenController.dart';

class ProductStatus_widget extends StatelessWidget {
  String custId;
  ProductStatus_widget({super.key, required this.custId});

  @override
  Widget build(BuildContext context) {
    print(custId);
    print("custIdcustId");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer2<CustomerCareWebMainProvider, ActivityLogsProvider>(
        builder: (context58, value, value10, child) {
      return Row(
        children: [
          Container(
            // height: height / 1.5,
            width: width / 1.95,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const ProductStatus_ViewMore(),
                // sizedBoxHT10,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  width: width / 2.15,
                  height: height / 1100,
                  color: greyEAED,
                ),
                InkWell(
                    onTap: () {
                      // value.fetchCustomerDetails(value.searchController.text);
                      value.fetchCustomerDetails(
                        value10.selectedCustomerID,
                      );
                      var customerData = value.customerDataList;
                    },
                    child: Customerdetails_Viewmore(
                      CustID: value10.selectedCustomerID,
                    )),





                sizedBoxHT15,
                CustomerCareCouponStatus(couponsData: value.couponData,),
                sizedBoxHT15,
              ],
            ),
          )
        ],
      );
    });
  }
}
