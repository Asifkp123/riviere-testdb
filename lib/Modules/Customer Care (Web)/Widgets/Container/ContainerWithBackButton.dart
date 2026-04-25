import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../add_customer.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../showDialogs/addNewCustomer.dart';

class ContainerWithBackButton extends StatelessWidget {
  const ContainerWithBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height:height/14,
      width: width,
      margin:  EdgeInsets.only(top: 5,),
      decoration: BoxDecoration(
        boxShadow: const [
          BoxShadow(
              color: Colors.black12,
              blurStyle: BlurStyle.outer,
              blurRadius: 5
          )
        ],
          borderRadius: BorderRadius.circular(18),
        color: whiteFFFF,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            InkWell(onTap:(){Navigator.pop(context, false);},child: Icon(Icons.arrow_back_ios,size: 20,)),
            sizedBoxWT15,
            Text_Widget(text: " Advanced Search ", fontSize: font16,fontweight: wt600,color: black1111,),
            sizedBoxWT15,
            Spacer(),
            Consumer2<CustomerCareWebMainProvider,SalesExecutiveProvider>(
              builder: (context,value1,salesProvider,child) {
                return InkWell(

                  onTap: () async {
                    await value1.getRegionsForAddNewCustomer();
                    if(value1.regionList.isNotEmpty) {

                      salesProvider.fetchPetBottlesAndAccessories(value1.regionList[0].regionName);
                    }
                    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
                    mobPro.clearAll();
                    value1.fetchAllProducts();
                    value1.fetchCoupons();
                    value1.changeTab(1);
                    value1.cleardata();
                    value1.jobrollSelectionFalse();
                    // carePro.selectedCustomerType = '';
                    // CustomerCareWebMainProvider pro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                    value1.fetchRoutes(context,value1.regionList.first.regionName);
                    value1. fetchFiveGallonBottlePrice(value1.regionList.first.regionName);
                    value1. fetchBottlePriceCalculation("0");
                    await value1
                        .getBuldingNameByLocationCCForNew(
                        value1.regionList.first.regionName, //_selectedRegion,
                        '',
                        '',filterByRoute: false);

                    callNext( AddNewCustomerScreen(), context);
                  },
                  child: Container(
                    width: width / 8.18,
                    height: 40,
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurStyle: BlurStyle.outer,
                          blurRadius: 5,
                        ),
                      ],
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add,
                          size: 15,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Text_Widget(
                          text: " Add Customer",
                          fontSize: font18,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ),
                );
              }
            ),
            sizedBoxWT15,

          ],
        ),
      ),
    );
  }
}
