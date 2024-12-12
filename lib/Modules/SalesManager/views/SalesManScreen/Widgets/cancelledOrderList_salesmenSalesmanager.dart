import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/phoneOrderslist.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/CompletedOrderList_Widget.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelled_orderList_widget.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class cancelledOrderList_salesmenSalesmanager extends StatelessWidget {
  const cancelledOrderList_salesmenSalesmanager({super.key});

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
            sizedBoxWT5,

            InkWell(
              onTap: () {
                callNext(Phoneorderslist(), context);
              },
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.only(top: 7),
                    child: Container(
                      padding:
                          EdgeInsets.only(top: 7, bottom: 7, left: 8, right: 8),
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
                    left: 112,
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
            itemBuilder: (context, index) => const CancelledOrderListWidget(
                  showFloorToggleButton: true,
                  showDeliveryButton: true,
                  bottleCount: '100',
                  locationName: '109 A - SHADIYA STC BUILDING',
                ),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount: 1),
      ],
    );
  }
}
