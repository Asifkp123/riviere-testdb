import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/CompletedOrderList_Widget.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class completedSalesmenList_salesmanager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
   completedSalesmenList_salesmanager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          children: [
            // sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(
                  Icons.corporate_fare_outlined,
                  size: 12,
                  color: black0000,
                ),
                sizedBoxWT3,
                Text_Widget(
                  text: 'Building',
                  fontSize: font12,
                  color: grey8181,
                ),
                sizedBoxWT5,
                const Image(
                  image: AssetImage('assets/icons/stackIcon.png'),
                  width: 12,
                  color: black0000,
                ),
                sizedBoxWT3,
                Text_Widget(
                  text: 'floor',
                  fontSize: font12,
                  color: grey8181,
                ),
                sizedBoxWT5,
                const Icon(
                  Icons.circle,
                  size: 12,
                  color: greenCF08,
                ),
                sizedBoxWT3,
                Text_Widget(
                  text: 'New',
                  fontSize: font12,
                  color: grey8181,
                ),
                sizedBoxWT5,
                const Icon(
                  Icons.remove_circle,
                  size: 12,
                  color: red30000,
                ),
                sizedBoxWT3,
                Text_Widget(
                  text: 'DND',
                  fontSize: font12,
                  color: grey8181,
                ),
                sizedBoxWT5,
              ],
            ),
            Spacer(),
            InkWell(
              onTap: () {
                callNext(PhoneOrdersScreen(userName: addedByName,
                  userId: addedById,
                  userPhone: addedByPhone,
                  userDesignation: 'SALESMAN',route: addedRegion,from:'Salesman'), context);
              },
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.only(top: 8),
                    child: Container(
                      padding:
                          EdgeInsets.only(top: 7, bottom: 7, left: 8, right: 8),
                      // height: height / 25,
                      // width: width / 2.9,
                      decoration: BoxDecoration(
                          color: blue8ED0,
                          borderRadius: BorderRadius.circular(18)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/phoneordericon.png",
                            color: whiteFFFF,
                            scale: 4,
                          ),
                          sizedBoxWT8,
                          Text_Widget(
                            text: "Phone Order",
                            fontSize: font14,
                            fontweight: wt400,
                            color: whiteFFFF,
                          )
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 2,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: red3B30,
                      child: Text_Widget(
                        text: "3",
                        fontSize: font10,
                        color: whiteFFFF,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        sizedBoxHT18,
        ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) =>  CompletedOrderList_Widget(
                  showFloorToggleButton: true,
                  showDeliveryButton: true,
                  bottleCount: '100',
                  locationName: '109 A - SHADIYA STC BUILDING',
              addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                ),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount: 3),
      ],
    );
  }
}
