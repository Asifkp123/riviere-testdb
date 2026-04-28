import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class UpdateDeliveryTimeButton extends StatelessWidget {
  String deliveryTime,customerId,phoneOrderId;
   UpdateDeliveryTimeButton({super.key,required this.deliveryTime,required this.customerId,required this.phoneOrderId,});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
        builder: (context48,salesmanPro,child) {
        return InkWell(
          onTap: () {
            salesmanPro.clearScheduledControllers();
            showEditDeliveryTimeDialog(context,customerId,phoneOrderId);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8),
            height: 30,
            decoration: BoxDecoration(
                color: blueF3FF, borderRadius: BorderRadius.circular(13)),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/updateTimeIcon (2).png",
                  scale: 4,
                ),
                sizedBoxWT5,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  height: 21,
                  decoration: BoxDecoration(
                      color: blue3F9D, borderRadius: BorderRadius.circular(11)),
                  child: const Center(
                    child: Text_Widget(
                      text: "Update Delivery Time",
                      fontSize: 10,
                      fontweight: FontWeight.w400,
                      color: whiteFFFF,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      }
    );
  }

  void showEditDeliveryTimeDialog(BuildContext context,String customerId,String phoneOrderId) {
    showDialog(
      context: context,
      builder: (BuildContext context85) {
        return AlertDialog(
          backgroundColor: greyF4F5,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                  child: Text_Widget(
                    text: "Add Delivery",
                    fontSize: 13,
                    fontweight: FontWeight.w600,
                  )),
              sizedBoxHT10,
              const Padding(
                padding: EdgeInsets.only(left: 8.0),
                child: Text_Widget(
                  text: "Delivery Time",
                  fontSize: 12,
                  color: grey5454,
                  fontweight: FontWeight.w400,
                ),
              )
            ],
          ),
          content: Consumer<SalesManProvider>(
              builder: (context48,salesmanPro,child) {
                return SizedBox(
                  height: 95,
                  width: 170,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(), // Prevents scrolling within the dialog
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // Number of columns
                      crossAxisSpacing: 13,
                      mainAxisSpacing: 14,
                      childAspectRatio: 4,
                    ),
                    itemCount: salesmanPro.getAvailableSlots().length,
                    itemBuilder: (BuildContext context55, int index) {
                      return GestureDetector(
                        onTap: () {
                          salesmanPro.updateRescheduleTime(index,salesmanPro.getAvailableSlots()[index]);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          decoration: BoxDecoration(
                            color: salesmanPro.selectedScheduleIndex == index ? blue8ED0 : whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: Text(
                              salesmanPro.getAvailableSlots()[index],
                              style: TextStyle(
                                color:salesmanPro. selectedScheduleIndex == index ? Colors.white : grey5454,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            Row(
              children: [
                Expanded(
                    child: SecondaryButton_Widget(
                        height: 37,
                        text: "Cancel",
                        onPressed: () {
                          Navigator.pop(context);
                        })),
                const SizedBox(
                  width: 12,
                ),
                Consumer<SalesManProvider>(
                  builder: (context58, provider, child) {
                    return Expanded(
                      child: PrimaryButton_Widget(
                          height: 37,
                          text: "Update",
                          onPressed: () {
                            provider.editDeliveryTime(customerId,phoneOrderId,context);
                          }),
                    );
                  },
                )
              ],
            ),
          ],
        );
      },
    );
  }
}

class EditDeliveryTimeButton extends StatelessWidget {
  String deliveryTime,customerId,phoneOrderId;
   EditDeliveryTimeButton({super.key,required this.deliveryTime,required this.customerId,required this.phoneOrderId,});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
        builder: (context48,salesmanPro,child) {
        // Find the latest delivery time from the provider list
        int index = salesmanPro.saleManPhoneOrdersList.indexWhere((e) => e.phoneOrderId == phoneOrderId);
        String latestDeliveryTime = index != -1 ? salesmanPro.saleManPhoneOrdersList[index].deliveryTime : deliveryTime;

        return InkWell(
          onTap: () {
            salesmanPro.editDeliveryVariableSet(latestDeliveryTime);
            showEditDeliveryTimeDialog(context,customerId,phoneOrderId);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            height: 30,
            decoration: BoxDecoration(
                color: blueF3FF, borderRadius: BorderRadius.circular(13)),
            child: Row(
              children: [
                sizedBoxWT3,
                Row(
                  children: [
                    Text(latestDeliveryTime,style: const TextStyle(
                      fontSize: 11,fontWeight: FontWeight.w400,

                    ),),
                    sizedBoxWT4,
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      height: 21,
                      decoration: BoxDecoration(
                          color: blue3F9D, borderRadius: BorderRadius.circular(11)),
                      child: const Center(
                        child: Text_Widget(
                          text: "Edit",
                          fontSize: 10,
                          fontweight: FontWeight.w400,
                          color: whiteFFFF,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      }
    );
  }

  void showEditDeliveryTimeDialog(BuildContext context,String customerId,String phoneOrderId) {
    showDialog(
      context: context,
      builder: (BuildContext context85) {
        return AlertDialog(
          backgroundColor: greyF4F5,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                  child: Text_Widget(
                text: "Add Delivery",
                fontSize: 13,
                fontweight: FontWeight.w600,
              )),
              sizedBoxHT10,
              const Padding(
                padding: EdgeInsets.only(left: 8.0),
                child: Text_Widget(
                  text: "Delivery Time",
                  fontSize: 12,
                  color: grey5454,
                  fontweight: FontWeight.w400,
                ),
              )
            ],
          ),
          content: Consumer<SalesManProvider>(
            builder: (context48,salesmanPro,child) {
              return SizedBox(
                height: 95,
                width: 170,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(), // Prevents scrolling within the dialog
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Number of columns
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 14,
                    childAspectRatio: 4,
                  ),
                  itemCount: salesmanPro.getAvailableSlots().length,
                  itemBuilder: (BuildContext context55, int index) {
                    return GestureDetector(
                      onTap: () {
                        salesmanPro.updateRescheduleTime(index,salesmanPro.getAvailableSlots()[index]);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: salesmanPro.selectedScheduleIndex == index ? blue8ED0 : whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Text(
                            salesmanPro.getAvailableSlots()[index],
                            style: TextStyle(
                              color:salesmanPro. selectedScheduleIndex == index ? Colors.white : grey5454,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            }
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            Row(
              children: [
                Expanded(
                    child: SecondaryButton_Widget(
                        height: 37,
                        text: "Cancel",
                        onPressed: () {
                          Navigator.pop(context);
                        })),
                const SizedBox(
                  width: 12,
                ),
                Consumer<SalesManProvider>(
                  builder: (context58, provider, child) {
                    return Expanded(
                      child: PrimaryButton_Widget(
                          height: 37,
                          text: "Update",
                          onPressed: () {
                            provider.editDeliveryTime(customerId,phoneOrderId,context);
                          }),
                    );
                  },
                )
              ],
            ),
          ],
        );
      },
    );
  }
}

class DeliveryTimeSelector extends StatefulWidget {
  const DeliveryTimeSelector({super.key});

  @override
  _DeliveryTimeSelectorState createState() => _DeliveryTimeSelectorState();
}

class _DeliveryTimeSelectorState extends State<DeliveryTimeSelector> {
  int selectedIndex = 0;

  final List<String> timeOptions = [
    "08:00 AM - 11:00 AM",
    "11:00 AM - 01:00 PM",
    "01:00 PM - 03:00 PM",
    "03:00 PM - 06:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      width: 170,
      child: GridView.builder(
        shrinkWrap: true,
        physics:
            const NeverScrollableScrollPhysics(), // Prevents scrolling within the dialog
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 13, mainAxisExtent: 35,
          mainAxisSpacing: 13,
          // Adjusts the height of the items
        ),
        itemCount: timeOptions.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index; // Update the selected index
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: selectedIndex == index ? blue8ED0 : whiteFFFF,
                borderRadius:
                    BorderRadius.circular(14), // Changed border radius
              ),
              child: Center(
                child: Text(
                  timeOptions[index],
                  style: TextStyle(
                    color: selectedIndex == index ? Colors.white : grey5454,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
