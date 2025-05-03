import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/SalesManager/controllers/Route_Controllers.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../modalClass/Focrequest.dart';
import '../focRequestsScreen.dart';
import '../salesManager_Alert_Screen.dart';

class PendingFocRequestsScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;

  PendingFocRequestsScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  _PendingFocRequestsScreenState createState() =>
      _PendingFocRequestsScreenState();
}

class _PendingFocRequestsScreenState extends State<PendingFocRequestsScreen> {


  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView(
        children: [
          sizedBoxHT8,
          Consumer<SalesManagerMainProvider>(
            builder: (context, provider, child) {
              return CustomAutocomplete(
                showTitle: false,
                height: 50,
                title: "",
                hintText: "Select Routes",
                options: provider.routeNumberChange,
                onSelected: (String selection) {
                  FocusScope.of(context).unfocus();
                  provider.setSelectedRoutes(selection);
                },
                borderRadius: 14,
              );
            },
          ),

          Consumer<SalesManagerMainProvider>(
            builder: (context, val, child) {
              print("gggggggggggg");
                  return DatePickerButtons(
                      onFilterApplied: (_) {
                        val.filterData(); // This updates provider.filteredData
                      }

                  );
                },
              ),



          Consumer<SalesManagerMainProvider>(
            builder: (context, val, child) {

              List<FOCCombinedModel> customerType = val.originalList;
              // Use originalList instead of filteredData/ Use filtered data if available, else original list

              if (customerType.isNotEmpty) {
                return ListView.separated(

                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: customerType.length,
                  itemBuilder: (context, index) => FOCRequestedPendingDetailCard(
                    showRedGreenIcon: false,
                    customerType: customerType[index],
                    index: index,
                    addedId: widget.addedById,
                    addedByName: widget.addedByName,
                    addedByPhone: widget.addedByPhone,
                  ),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                );
              } else {
                return Center(child: Text("No records found"));
              }
            },
          ),

        ],
      ),
    );
  }
}



class FOCRequestedPendingDetailCard extends StatelessWidget {

   FOCRequestedPendingDetailCard(
      {super.key,
      required this.customerType,
      required this.showRedGreenIcon,
      required this.index,
        required this.addedId,
        required this.addedByName,
        required this.addedByPhone,
      });
   final FOCCombinedModel customerType;
  final bool showRedGreenIcon;
  final int index;
  String addedId;
  String addedByName;
  String addedByPhone;

  @override
  Widget build(BuildContext context) {
    final focProvider = Provider.of<SalesManagerHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    bool isApproved = focProvider.getApprovalStatus(index);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: 'New Customer',
            fontSize: 13,
            fontweight: wt400,
          ),
          Text_Widget(
            text: customerType.remarks.toString(),
            fontSize: 13,
            fontweight: wt400,
            color: redF0303,
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerType == "Residence Customer"
                            ? Icon(
                                CupertinoIcons.person,
                                color: Colors
                                    .blue, // Replace with your blue3F9D color
                                size: 13,
                              )
                            : customerType == "Corparate Customer"
                                ? Image.asset(
                                    "assets/icons/corporate.png",
                                    scale: 2.5,
                                    color: blue3F9D,
                                  )
                                : customerType == "Residence Customer"
                                    ? Image.asset(
                                        "assets/images/person.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )
                                    : customerType == "Shop"
                                        ? Image.asset(
                                            "assets/icons/shop.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )
                                        : Image.asset(
                                            "assets/icons/watchman.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: customerType.customerCategory.toString(),
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              Text_Widget(
                text: customerType.requestDate.toString(),
                fontSize: 13,
                fontweight: wt400,
              )
            ],
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: customerType.buildingName.toString(),
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          CustomerCardWidgetForSalesManager(
            showContactButtons: true, roomNumber: customerType.roomNumber.toString(),customereName: customerType.customerName.toString(),
            customerPhone:customerType.customerPhone.toString(),customerId:customerType.customerId.toString(),bottlecount: customerType.numberOfBottles.toString(),
              building: customerType.buildingNumber.toString(),floor: customerType.floornumber.toString(),price: customerType.price.toString(),
         customerlat: customerType.customerlat.toString(),customerlong: customerType.customerlong.toString(), ),
          sizedBoxHT8,
          Row(
            children: [
              Expanded(
                child:
                    Consumer<RouteProvider>(builder: (context1, value1, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InkWell(
                        onTap: () {
                          value1.decrementMissingFoc(index);
                        },
                        child: CircleAvatar(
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
                        text:
                            '${value1.valuesMissingCountFoc[index].toString()}',
                        fontSize: font22,
                        fontweight: wt500,
                      ),
                      InkWell(
                        onTap: () {
                          value1.incrementMissingFoc(index);
                        },
                        child: CircleAvatar(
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
                }),
              ),
              sizedBoxWT8,
              Expanded(
                child: InkWell(
                  onTap: () async {
                    focProvider.toggleApprovalStatus(index);
                    await Future.delayed(Duration(seconds: 1));
                    assignSuccessAlertDialog(context,addedId,addedByName,addedByPhone);
                    await Future.delayed(Duration(seconds: 2));
                    back(context);
                  },
                  child: Consumer<SalesManagerHomeScreenProvider>(
                    builder: (context, focProvider, child) {
                      bool isApproved = focProvider.getApprovalStatus(index);

                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isApproved
                              ? Color(0xDBF3FF).withOpacity(1)
                              : blue8ED0,
                          borderRadius: BorderRadius.circular(23),
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: isApproved ? "Approved" : "Approve",
                            fontSize: 16,
                            fontweight: wt500,
                            color:
                                isApproved ? Color(0xFF2C3F9D) : Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class DatePickerButtons extends StatefulWidget {
  final Function(List<FOCCombinedModel>) onFilterApplied;

  DatePickerButtons({required this.onFilterApplied});

  @override
  _DatePickerButtonsState createState() => _DatePickerButtonsState();
}

class _DatePickerButtonsState extends State<DatePickerButtons> {
  DateTime? fromDate;
  DateTime? toDate;

  Future<void> selectDate(BuildContext context, bool isFromDate) async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = DateTime(2000);
    DateTime lastDate = DateTime(2100);

    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null) {
      setState(() {
        if (isFromDate) {
          fromDate = pickedDate;
          provider.fromDate = pickedDate;
        } else {
          toDate = pickedDate;
          provider.toDate = pickedDate;
        }
      });

      // Call the filterData function in provider
      provider.filterData(); // ✅ Call filter function here
      widget.onFilterApplied(provider.filteredData); // ✅ Then send the updated data
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // From Date Picker
          Expanded(
            child: GestureDetector(
              onTap: () => selectDate(context, true),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      fromDate != null
                          ? DateFormat('dd-MM-yyyy').format(fromDate!)
                          : 'From Date',
                      style: TextStyle(color: Colors.black),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.calendar_month, color: Colors.black),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // To Date Picker
          Expanded(
            child: GestureDetector(
              onTap: () => selectDate(context, false),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      toDate != null
                          ? DateFormat('dd-MM-yyyy').format(toDate!)
                          : 'To Date',
                      style: TextStyle(color: Colors.black),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.calendar_month, color: Colors.black),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


