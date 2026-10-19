import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../controllers/salesmanHomeScreenController.dart';

class RescheduleDeliveryButton extends StatelessWidget {
  String phoneOrderId;
   RescheduleDeliveryButton({super.key,required this.phoneOrderId});

  @override
  Widget build(BuildContext context) {
    print("jdnhbubybcye : "+phoneOrderId);
    return Consumer<SalesManProvider>(
      builder: (context23,salesmanPro,child) {
        return InkWell(
            onTap: () {
              salesmanPro.clearScheduledControllers();
              showDeliveryTimeDialog(context,phoneOrderId);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              height: 30,
              decoration: BoxDecoration(
                  color: blueF3FF, borderRadius: BorderRadius.circular(13)),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_month_outlined,
                    size: 21,
                  ),
                  sizedBoxWT5,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    height: 21,
                    decoration: BoxDecoration(
                        color: blue3F9D, borderRadius: BorderRadius.circular(13)),
                    child: const Center(
                      child: Text_Widget(
                        text: "Reschedule Delivery",
                        fontSize: 9.5,
                        fontweight: FontWeight.w400,
                        color: whiteFFFF,
                      ),
                    ),
                  )
                ],
              ),
            ));
      }
    );
  }

  void showDeliveryTimeDialog(BuildContext context,String phoneOrderId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: greyF4F5,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                  child: Text_Widget(
                text: "Reschedule Delivery",
                fontSize: 13,
                fontweight: FontWeight.w600,
              )),
              sizedBoxHT10,
              const Padding(
                padding: EdgeInsets.only(left: 8.0),
                child: Text_Widget(
                  text: "Delivery Date",
                  fontSize: 12,
                  color: grey5454,
                  fontweight: FontWeight.w400,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Consumer<SalesManProvider>(
                        builder: (context32,salesmanPro,child) {
                        return Container(
                          padding: const EdgeInsets.only(left: 15),
                          height: 40,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextField(
                            controller: salesmanPro.scheduleDeliveryDateCt,
                            readOnly: true,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Select Date",
                              hintStyle: TextStyle(
                                fontSize: 13,
                                color: grey5454,
                              ),
                              contentPadding: EdgeInsets.zero,
                            ),
                            style: const TextStyle(
                              fontSize: 13,
                              color: grey5454,
                            ),
                          ),
                        );
                      }
                    ),
                  ),
                  sizedBoxWT10,
                  Consumer<SalesManProvider>(
                    builder: (context32,salesmanPro,child) {
                      return InkWell(
                        onTap: () {
                          final tomorrow = DateTime.now().add(const Duration(days: 1));
                          salesmanPro.selectDateDialogue(
                            context: context,
                            lastDate: DateTime(2100),
                            firstDate: tomorrow,
                            initialDate: tomorrow,
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              salesmanPro.updateRescheduleDate(selectedDate);
                            },
                          );
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.calendar_month_outlined),
                        ),
                      );
                    }
                  )
                ],
              ),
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
          content: const DeliveryTimeSelector(),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            Row(
              children: [
                Expanded(
                    child: SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () {
                          Navigator.pop(context);
                        })),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child:    Consumer<SalesManProvider>(
                      builder: (context33,salesmanPro,child) {
                      return PrimaryButton_Widget(
                          text: "Update",
                          onPressed: () {

                            salesmanPro.reschedulePhoneOrderDelivery(phoneOrderId);
                            Navigator.pop(context);
                          });
                    }
                  ),
                )
              ],
            ),
          ],
        );
      },
    );
  }
}

class DeliveryTimeSelector extends StatelessWidget {
  const DeliveryTimeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context23,salesmanPro,child) {
        return SizedBox(
          height: 100,
          width: 150,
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
    );
  }
}
