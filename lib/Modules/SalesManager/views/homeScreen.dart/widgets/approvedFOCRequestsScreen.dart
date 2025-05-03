import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Widgets/custom_autocomplete_search.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../modalClass/Focrequest.dart';
import '../../../modalClass/MissingAndExcessModel.dart';
import '../focRequestsScreen.dart';

class ApprovedFocRequestsScreen extends StatelessWidget {
 final String addedRegion;
 ApprovedFocRequestsScreen({
   super.key,
   required this.addedRegion,

 });
  final List<String> customerType = [
    'Corparate Customer',
    'Residence Customer',
    'Watchman',
    'Shop',
  ];
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      child: ListView(
        children: [
          sizedBoxHT8,
          Consumer<SalesManagerMainProvider>(
              builder: (context32,salesManagerPro,child) {
                return PopupMenuButton<RoutesForSalesManagerModel>(
                  position: PopupMenuPosition.under,
                  color: Colors.white,
                  child: Container(
                    width: width,
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child:  Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          salesManagerPro.selectedRoute.isNotEmpty?salesManagerPro.selectedRoute:'Route',
                          style: const TextStyle(
                            fontSize: 14,
                            fontFamily: "Poppins",
                            color: Colors.black,
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down), // Dropdown icon
                      ],
                    ),
                  ),
                  onSelected: (RoutesForSalesManagerModel newValue) {
                    salesManagerPro.selectRouteNumber(newValue.routeName);



                  },
                  itemBuilder: (BuildContext context58) {
                    return salesManagerPro.salesManagerRoutes.map<PopupMenuEntry<RoutesForSalesManagerModel>>((RoutesForSalesManagerModel value) {
                      return PopupMenuItem<RoutesForSalesManagerModel>(
                        value: value,
                        child: Text(
                          value.routeName,
                          style: const TextStyle(
                            fontSize: 14,
                            fontFamily: "Poppins",
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList();
                  },
                );
              }
          ),
          const SizedBox(height: 5,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:15),
            child: Row(
              children: [
                Consumer2<SalesManagerMainProvider,SalesManagerHomeScreenProvider>(
                    builder: (context32,salesManagerPro,smPro,child) {
                      return Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: (){
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate:DateTime.now() ,
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {
                                if(salesManagerPro.selectedRoute!=''){
                                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                  DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                  salesManagerPro.setSalesReportFromDate(selectedDate);



                                  salesManagerPro.fetchFOCStatusRouteWiseData(addedRegion,'APPROVED',firstDate,endDate,salesManagerPro.selectedRoute);


                                }else{
                                  showSnackbar(context,"Please select route");
                                }
                              },
                            );
                          },
                          child: Container(
                            height:height/17.5,
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color:whiteFFFF,
                            ),

                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(text:salesManagerPro.salesReportFromDate.isNotEmpty?salesManagerPro.salesReportFromDate:"From Date", fontSize: font13),
                                const SizedBox(width: 7,),
                                const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                              ],
                            ),

                          ),
                        ),
                      );
                    }
                ),
                sizedBoxWT15,
                Consumer2<SalesManagerMainProvider,SalesManagerHomeScreenProvider>(
                    builder: (context32,salesManagerPro,smPro,child) {
                      return Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: (){
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate:DateTime.now() ,
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {
                                if(salesManagerPro.salesReportFromDateTime!=null){
                                  if (!selectedDate.isBefore(salesManagerPro.salesReportFromDateTime!)) {
                                    DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                    salesManagerPro.setSalesReportToDate(selectedDate);

                                    salesManagerPro.fetchFOCStatusRouteWiseData(addedRegion,'APPROVED',salesManagerPro.salesReportFromDateTime!,endDate,salesManagerPro.selectedRoute);


                                  }else{
                                    showSnackbar(context,"Please select a To Date that is after the From Date");
                                  }
                                }else{
                                  showSnackbar(context,"Please select from Date");
                                }
                              },
                            );
                          },
                          child: Container(

                            height:height/17.5,

                            // width: width/2.2,
                            // margin: const EdgeInsets.symmetric(horizontal: 15),
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color:whiteFFFF,
                            ),
                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(text:salesManagerPro.salesReportToDate.isNotEmpty?salesManagerPro.salesReportToDate:"To Date", fontSize: font13),
                                const SizedBox(width: 7,),
                                const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                ),
              ],
            ),
          ),
          const SizedBox(height: 5,),

          Consumer<SalesManagerMainProvider>(
            builder: (context, val, child) {

              List<FOCCombinedModel> customerType = val.combinedList;
              // Use originalList instead of filteredData/ Use filtered data if available, else original list

              if (customerType.isNotEmpty) {
                return ListView.separated(

                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: customerType.length,
                  itemBuilder: (context, index) =>FOCRequestedApproveDetailCard(
                      showRedGreenIcon: false,
                      customerType: customerType[index]),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                );
              } else {
                return Center(child: Text("No records found"));
              }
            },
          ),        ],
      ),
    );
  }
}

class FOCRequestedApproveDetailCard extends StatelessWidget {
  const FOCRequestedApproveDetailCard(
      {super.key,
        required this.customerType,
        required this.showRedGreenIcon,
       });
  final FOCCombinedModel customerType;
  final bool showRedGreenIcon;

  @override
  Widget build(BuildContext context) {
    final focProvider = Provider.of<SalesManagerHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
                text: customerType.requestDate?.toString() ?? "No date",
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
            showContactButtons: true,
            roomNumber: customerType.roomNumber.toString(),
            customereName: customerType.customerName.toString(),
            customerPhone: customerType.customerPhone.toString(),
            customerId: customerType.customerId.toString(),
            bottlecount: customerType.numberOfBottles.toString(),
            building: customerType.buildingNumber.toString(),
            floor: customerType.floorNumber.toString(),
            price: customerType.price.toString(),
            customerlat: customerType.customerLat.toString(),
            customerlong: customerType.customerLong.toString(),
            routenumber:  customerType.routeNumber.toString(),
          ),
          sizedBoxHT8,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(
                text: 'Approved Bottles',
                fontSize: font12,
                fontweight: wt500,
                color: grey5454,
              ),
              Text_Widget(
                text: customerType.numberOfBottles.toString(),
                fontSize: font13,
                fontweight: wt600,
                color: Colors.black,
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
