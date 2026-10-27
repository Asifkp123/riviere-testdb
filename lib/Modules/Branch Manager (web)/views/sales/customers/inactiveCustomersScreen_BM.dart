import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/customers/showDialogBox/showAddNewCustomerDialog.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/utils/extention.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../Widgets/enableSwitch_Widget.dart';
import '../../../../../Widgets/locationTextfield_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Admin(web)/models/adminModels.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../Sales Men/bm_pagination_active_customer.dart';

class InactiveCustomersScreenBm extends StatelessWidget {
  const InactiveCustomersScreenBm({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Consumer<CustomerCareWebMainProvider>(
        builder: (context,value,child) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    Text_Widget(
                      text: 'Customers',
                      fontSize: font18,
                      fontweight: wt500,
                    ),
                    Spacer(),
                  ],
                ),
              ),
              value.isLoading
                  ? const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: blue0DED,
                        ),
                      ),
                    )
                  : value.customerList.isEmpty
                      ? const Expanded(
                          child: Center(child: Text("No customers found")))
                      : Expanded(
                          child: SizedBox(
                              width: width * 0.8,
                              child: _buildActiveCustomerTable(
                                  value.customerList, context)),
                        ),
            ],
          );
        }
    );
  }
}
class InactiveCustomersScreenGM extends StatelessWidget {
  const InactiveCustomersScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Consumer<CustomerCareWebMainProvider>(
        builder: (context,value,child) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    Text_Widget(
                      text: 'Customers',
                      fontSize: font18,
                      fontweight: wt500,
                    ),
                    Spacer(),
                  ],
                ),
              ),
              value.isLoading
                  ? const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: blue0DED,
                        ),
                      ),
                    )
                  : value.customerList.isEmpty
                      ? const Expanded(
                          child: Center(child: Text("No customers found")))
                      : Expanded(
                          child: SizedBox(
                              width: width * 0.8,
                              child: _buildActiveCustomerTable(
                                  value.customerList, context)),
                        ),
            ],
          );
        }
    );
  }
}
class LocationButton extends StatelessWidget {
  final String locationName;

  const LocationButton({
    Key? key,
    required this.locationName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(builder: (context, i, child) {
      bool isSelected = i.selectedLocation == locationName;
      return GestureDetector(
        onTap: () {
          context.read<MainProvider>().updateLocation(locationName);
        },
        child: Container(
          width: 154,
          padding: EdgeInsets.symmetric(
            vertical: 9.5,
          ),
          margin: EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? blue8ED0 : whiteFFFF, // Background color
            borderRadius: BorderRadius.circular(16), // Rounded corners
            boxShadow: [
              BoxShadow(
                color: greyDADA,
                blurRadius: 1,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image(
              //   image: AssetImage('assets/web/icons/locationNew.png'),
              //   width: 16,
              //   color:isSelected? whiteFFFF:grey5454,
              // ),

              // Image.asset('assets/web/icons/locationNew.png',scale: 1, ),
              Icon(Icons.location_on_outlined,
                  color: isSelected ? whiteFFFF : grey5454), // Location icon
              SizedBox(width: 8),
              Text_Widget(
                text: locationName,
                fontSize: font14,
                color: isSelected ? whiteFFFF : grey5454,
              )
            ],
          ),
        ),
      );
    });
  }
}
Widget _buildActiveCustomerTable(
    List<CustomerDetails> customers, BuildContext context) {
  final extraProvider = Provider.of<CustomerCareWebMainProvider>(context);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  final headings = [
    "SL.No",
    "Region",
    "Route",
    "Customer Name",
    "Customer ID",
    "Joined Date",
    "Mobile Number",
    "Service Day",
    "DSR Bottles",
    "Address",
    "Building Name",
    "Floor Number",
    "Room Number",
    "Date Of Enquiry",
    "Follow Up Date",
    "Customer Status",
  ];

  return Column(
    children: [
      Expanded(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Table(
              border: const TableBorder.symmetric(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10)),
                inside: BorderSide(color: Colors.transparent, width: 1),
              ),
              columnWidths: {
                for (int i = 0; i < headings.length; i++)
                  i: i==4?const FixedColumnWidth(200):const FixedColumnWidth(150),
              },
              children: [
                _buildTableRow(headings, isHeading: true, width: width, height: height),
                ...List.generate(customers.length, (index) {
                  final customer = customers[index];

                  final formattedJoinedDate = customer.addedDate != null
                      ? "${customer.addedDate!.day.toString().padLeft(2, '0')}/"
                      "${customer.addedDate!.month.toString().padLeft(2, '0')}/"
                      "${customer.addedDate!.year}"
                      : "";

                  final formattedFollowUpDate = customer.followUpDate != null
                      ? "${customer.followUpDate!.day.toString().padLeft(2, '0')}/"
                      "${customer.followUpDate!.month.toString().padLeft(2, '0')}/"
                      "${customer.followUpDate!.year}"
                      : "";

                  final formattedEnquiryDate = customer.enquiryDate != null
                      ? "${customer.enquiryDate!.day.toString().padLeft(2, '0')}/"
                      "${customer.enquiryDate!.month.toString().padLeft(2, '0')}/"
                      "${customer.enquiryDate!.year}"
                      : "";

                  final List<String> rowData = [
                    // (index + 1).toString(),
                    customer.slNO.toString(),
                    customer.region,
                    customer.routeNumber,
                    customer.customerName,
                    customer.customerId,
                    formattedJoinedDate,
                    customer.mobilenumber,
                    customer.serviceDay.join(', '),
                    // "Monday",
                    customer.dsrBottleCount.toString(),
                    customer.location,
                    customer.buildingName,
                    customer.floor,
                    customer.roomNumber,
                    formattedEnquiryDate,
                    formattedFollowUpDate,
                    customer.status,
                  ];

                  return _buildTableRow(rowData,
                      isHeading: false,
                      isOddRow: index % 2 == 1,
                      customer: customer, width: width, height: height);
                }),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
TableRow _buildTableRow(
    List<String> cells, {
      required bool isHeading,
      bool isOddRow = false,
      CustomerDetails? customer,
      required double width,
      required double height
    }) {

  List<String> status = ["ACTIVE", 'INACTIVE', "VACATION"];
  return TableRow(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
          topLeft: isHeading ? const Radius.circular(10) : const Radius.circular(0),
          topRight: isHeading ? const Radius.circular(10) : const Radius.circular(0)),
      color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
    ),
    children: cells.map((cell) {
      Widget content = status.contains(cell)?
      Container(
        alignment: Alignment.center,
        height: height / 15,
        child: Container(
          width: width / 18,
          height: height / 26,
          decoration: BoxDecoration(
            color: cell == "ACTIVE" ? webFC7 : cell == "VACATION" ? yellowFF00 : webBC8,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              cell,
              textAlign: TextAlign.center,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            ),
          ),
        ),
      )
          :Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        child: Text(
          cell.toShortDays(),
          textAlign: TextAlign.center,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            fontWeight: wt500,
            fontSize: font12,
            color: black1111,
          ),
        ),
      );

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: content,
      );
    }).toList(),
  );
}
