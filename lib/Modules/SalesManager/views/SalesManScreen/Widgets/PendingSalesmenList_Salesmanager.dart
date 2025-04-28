import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

class PendingSalesmenList_Salesmanager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
   PendingSalesmenList_Salesmanager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});

  @override
  Widget build(BuildContext context) {
    print(addedRegion+"fffffffff");
    final List<String> buildingNames = [
      '109 A - SHADIYA STC BUILDING',
      '205 B - AL NOOR RESIDENCY',
      '310 C - SUNRISE APARTMENTS',

    ];
    var width=MediaQuery.of(context).size.width;
    return Column(
      children: [

        SizedBox(
          width: width / 1.08,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Row(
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
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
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
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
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
                  ],
                ),
              ),
              SizedBox(
                  child: Row(
                    children: [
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
                    ],
                  )),
              sizedBoxWT10,
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Consumer<SalesManagerMainProvider>(
                      builder: (context, value, child) {
                      return InkWell(
                        onTap: () {
                          value.fetchPhoneOrdersForSalesManagerByRoute(addedRegion,'PENDING',addedById);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PhoneOrdersScreen(route: addedRegion,userPhone: addedByPhone,userDesignation: 'SALESMAN',userId: addedById,userName: addedByName,from:'Salesman'),
                              ));
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 7, vertical: 8),
                          decoration: BoxDecoration(
                            color: blue8ED0,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset("assets/icons/order.png", scale: 2),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Phone Orders",
                                fontSize: 13,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  ),
                  Positioned(
                    top: -6,
                    right: 0,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        "3",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
            sizedBoxHT18,

        ListView.separated(
            shrinkWrap: true,
            physics:  NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) =>  PendingDetailsCardWidget(
                  showFloorToggleButton: true,
                  showDeliveryButton: true,
                  bottleCount: '100',
                  locationName:  buildingNames[index],
              addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                ),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount: buildingNames.length),
      ],
    );
  }
}
