import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Constants/my_functions.dart';
import '../../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:intl/intl.dart';
import 'package:flutter/cupertino.dart';

class OrderNowDialogSubApp extends StatelessWidget {
  CustomerDetailsModel customerData;
   OrderNowDialogSubApp({Key? key, required this.customerData,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Consumer<LoginProvider>(builder: (context1, value, child) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Dialog(
          backgroundColor: whiteF1F1,
          insetPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          child: Container(
            width: double.infinity,
            // width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: whiteF1F1,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4, // Adjusted blur radius for smaller shadow
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Consumer<SalesManProvider>(
                          builder: (context23,salesManPro,child) {
                            return InkWell(
                              onTap: () async {
                                salesManPro.selectDateDialogue(context: context,
                                  lastDate: DateTime(2100),
                                  firstDate: DateTime.now(),
                                  initialDate: DateTime.now(),
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) {
                                    salesManPro.phoneOrderSelectDatetime=selectedDate;
                                    String dateFormat= DateFormat('dd-MM-yyyy').format(selectedDate);
                                    salesManPro.phoneDateSelected(dateFormat);
                                  },
                                );
                              },
                              child:Container(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(salesManPro.phoneOrderSelectDate.isEmpty?
                                    'Select Date':salesManPro.phoneOrderSelectDate,style: TextStyle(
                                      color: salesManPro.phoneOrderSelectDate.isEmpty
                                          ? Colors.grey
                                          : Colors.black, fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    ),),
                                    const SizedBox(width: 8),
                                    const Icon(
                                      Icons.calendar_month_outlined,
                                      color: grey5454,
                                    ),
                                  ],
                                ),),
                            );
                          }
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Consumer<SalesManProvider>(
                        builder: (context53, salesManPro, child) {
                          return Container(
                            height: 44,
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: PopupMenuButton<String>(
                              color: Colors.white,
                              initialValue: salesManPro.selectedDeliveryTime,
                              offset: const Offset(15, 0),
                              position: PopupMenuPosition.under,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: width*.32,
                                    child: Text(
                                      salesManPro.selectedDeliveryTime.isEmpty
                                          ? 'Delivery Time'
                                          : salesManPro.selectedDeliveryTime,
                                      style: TextStyle(
                                        color: salesManPro.selectedDeliveryTime.isEmpty
                                            ? Colors.grey
                                            : Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.keyboard_arrow_down,
                                    size: 20,
                                  ),
                                ],
                              ),
                              onSelected: (String newValue) {
                                salesManPro.deliveryTimeSelection(newValue);
                              },
                              itemBuilder: (BuildContext context) {
                                return salesManPro.getAvailableSlots().map((String time) {
                                  return PopupMenuItem<String>(
                                    value: time,
                                    child: Text(
                                      time,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  );
                                }).toList();
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 24),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Five Gallon Bottle',
                            fontSize: font16,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                          Text_Widget(
                            text: '${customerData.customerPrice} AED / Bottle',
                            fontSize: font16,
                            fontweight: FontWeight.w500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                CupertinoIcons.tag,
                                size: 24,
                                color: black0000,
                              ),
                              sizedBoxWT20,
                              Text_Widget(
                                text: 'Sales',
                                fontSize: font16,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 107,
                            child: Consumer<SalesManProvider>(
                                builder: (context34,salesmanPro,child) {
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: salesmanPro.decrementPhoneOrderSale,
                                        child: const CircleAvatar(
                                          radius: 15,
                                          backgroundColor: blueF3FF,
                                          child: Icon(
                                            CupertinoIcons.minus,
                                            color: blue3F9D,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                      Text_Widget(
                                        text: '${salesmanPro.phoneOrderDsrSaleCount}',
                                        fontSize: font22,
                                        fontweight: wt500,
                                      ),
                                      InkWell(
                                        onTap: (){
                                          salesmanPro.incrementPhoneOrderSale(customerData.dsrBottles);
                                        },
                                        child: const CircleAvatar(
                                          radius: 15,
                                          backgroundColor: blueF3FF,
                                          child: Icon(
                                            CupertinoIcons.plus,
                                            color: blue3F9D,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Column(
                  children: [
                    Align(
                      alignment: const Alignment(-0.88, 0),
                      child: Text(
                        'Remarks',
                        style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                color: grey5454,
                                fontSize: font13,
                                fontWeight: wt400)),
                      ),
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Consumer<SalesManProvider>(
                        builder: (context23,salesmanPro,child) {
                          return TextFormField(
                            controller:salesmanPro.phoneOrderRemarkCt,
                            keyboardType: TextInputType.multiline,

                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                              fillColor: whiteFFFF,
                              filled: true,
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              hintStyle: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 5,
                          );
                        }
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10, left: 13, right: 13),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Expanded(
                        child: Consumer2<SalesManProvider,AuthProviderForSalesMan>(
                            builder: (context23,salesManPro,authPro,child) {
                              return PrimaryButton_Widget(
                                text: "Create Order",
                                onPressed: ()=>runOnce(() {
                                  if (salesManPro.phoneOrderSelectDatetime != null) {
                                    if (salesManPro.selectedDeliveryTime.isNotEmpty) {
                                      if (salesManPro.phoneOrderDsrSaleCount > 0) {
                                        salesManPro.createPhoneOrderBySalesManOrDriver(
                                            customerData, customerData.customerId, customerData.customerName, customerData.customerPhone,"CUSTOMER");
                                        showConfirmationDialog(context);
                                      } else {
                                        showSnackbar(context, "Please select sales count");
                                      }
                                    } else {
                                      showSnackbar(context, "Please select delivery time");
                                    }
                                  } else {
                                    showSnackbar(context, "Please select date");
                                  }
                                }),

                              );
                            }
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
              ],
            ),
          ),
        ),
      );
    });
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          canPop:false,
          child: AlertDialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/images/Comfirm_Successfull.gif",
                  scale: 7,
                ),
                const Text(
                  'Order Successfully Created',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                Consumer<SalesManProvider>(
                    builder: (context23,salesManPro,child) {
                      return PrimaryButton_Widget(
                        text: "Continue",
                        onPressed: () async {
                          back(context);
                          back(context);
                               },
                      );
                    }
                ),
              ],
            ),
            backgroundColor: whiteFFFF,
          ),
        );
      },
    );
  }


  Widget _buildDayButton(String day, bool isSelected,BuildContext context) {
    return Consumer<LoginProvider>(builder: (context1, value2, child) {
      bool isSelected = value2.selectedDaySubApp == day;
      double width = MediaQuery.of(context).size.width;
      return InkWell(
        onTap: () {
          value2.selectDaySubApp(day);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF008ED0) : Colors.grey[200],
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Subtle black shadow
                blurRadius: 4, // Adjusted blur radius for smaller shadow
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: InkWell(
              onTap: () {
                value2.selectDaySubApp(day);
              },
              child: Text(
                day,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: width/34.25,
                  color: isSelected ? Colors.white : Colors.grey,
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
