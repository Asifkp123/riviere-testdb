import 'package:flutter/material.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../modalClass/activityModel.dart';

void activityLogsShowDialogue(BuildContext context, ActivityModel model) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return AlertDialog(
        backgroundColor: clFFFFFF,
        title: const Text("Shift Location"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              sizedBoxHT10,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Customer Status",
                            fontSize: font9,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          Text_Widget(
                            text: model.customerStatus ?? "-",
                            fontSize: font12,
                            fontweight: wt700,
                            color: greenCB00,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Phone Number 1",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.customerPhoneNumber[0],
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Emirates",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedRegion ?? model.customerRegion ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Location",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.location ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: blue8ED0,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Landmark",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedLandmark ?? model.landMark ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Floor",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedFloor ?? model.customerFloorNo ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Weekly Average Consumption",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: "-", // No direct mapping in ActivityModel
                            fontSize: font12,
                            fontweight: wt700,
                            color: blue8ED0,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Phone Number 2",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: "-", // No direct mapping in ActivityModel
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Route",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedRoute ?? model.customerRoute ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Street Name",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedStreet ?? model.streetName ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Building Name",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedBuildingName ?? model.customerBuildingName ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Room Number",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedRoomNo ?? model.customerRoomNo ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Customer Price",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: "-", // No direct mapping in ActivityModel
                            fontSize: font12,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "WhatsApp Number",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: "-", // No direct mapping in ActivityModel
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Service Day",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.deliveryDay.join(',') ?? model.customerDeliveryDay.join(',') ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Main Road",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.mainRoad ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Building Number",
                            fontSize: font9,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Text_Widget(
                            text: model.shiftedBuildingNumber ?? "-",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT45,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text("Close"),
          ),
        ],
      );
    },
  );
}
