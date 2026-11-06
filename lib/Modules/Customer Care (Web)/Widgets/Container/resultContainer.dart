import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/customer.dart';

class resultContainerWidget extends StatelessWidget {
  final Customer customer; // Accept the entire Customer object

  const resultContainerWidget({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: width / 2.1,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 10),
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context, custCarePro, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              child: Tooltip(
                                message: customer.customerName ?? 'Unknown',
                                child: Text_Widget(
                                  text: customer.customerName ?? 'Unknown',
                                  fontSize: font14,
                                  fontweight: wt500,
                                  maxLine: 1,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text_Widget(
                              text: customer.customer_status ?? 'N/A',
                              fontSize: font10,
                              fontweight: wt700,
                              color:
                                  (customer.customer_status?.toLowerCase() ==
                                          'active')
                                      ? greenCB00
                                      : Colors.red,
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text_Widget(
                                text: customer.customer_category ??
                                    'Residence Customer',
                                fontSize: font8,
                                color: blue3F9D,
                                fontweight: wt600,
                              ),
                            ),
                            if (customer.customerPhone != null &&
                                customer.customerPhone!.trim().isNotEmpty) ...[
                              const SizedBox(width: 10),
                              Text_Widget(
                                text: customer.customerPhone!.trim(),
                                fontSize: font11,
                                fontweight: wt500,
                                color: black1111,
                              ),
                            ],
                            const SizedBox(width: 10),
                            InkWell(
                              onTap: () {
                                String custCode = (customer.customerCode != null &&
                                        customer.customerCode!.trim().isNotEmpty)
                                    ? customer.customerCode!
                                    : '-';
                                String name = (customer.customerName != null &&
                                        customer.customerName!.trim().isNotEmpty)
                                    ? customer.customerName!
                                    : '-';
                                String number = (customer.customerPhone != null &&
                                        customer.customerPhone!.trim().isNotEmpty)
                                    ? customer.customerPhone!
                                    : '-';
                                String loc = (customer.location != null &&
                                        customer.location!.trim().isNotEmpty)
                                    ? customer.location!
                                    : '-';
                                String bldg = (customer.buildingName != null &&
                                        customer.buildingName!.trim().isNotEmpty)
                                    ? customer.buildingName!
                                    : '-';
                                String bldgNo =
                                    (customer.building_numbert != null &&
                                            customer.building_numbert!.trim().isNotEmpty)
                                        ? customer.building_numbert!
                                        : '-';
                                String floor = (customer.floor != null &&
                                        customer.floor!.trim().isNotEmpty)
                                    ? customer.floor!
                                    : '-';
                                String room = (customer.roomNumber != null &&
                                        customer.roomNumber!.trim().isNotEmpty)
                                    ? customer.roomNumber!
                                    : '-';
                                String serviceDay = (customer.deliveryDay is List &&
                                        customer.deliveryDay!.isNotEmpty)
                                    ? customer.deliveryDay!.join(', ')
                                    : (customer.deliveryDay != null &&
                                            customer.deliveryDay.toString().trim().isNotEmpty
                                        ? customer.deliveryDay.toString()
                                        : '-');
                                String custId = customer.id.trim().isNotEmpty
                                    ? customer.id
                                    : '-';

                                String text = "\nCustomer Code : $custCode"
                                    "\nName : $name"
                                    "\nNumber : $number"
                                    "\nLocation : $loc"
                                    "\nBuilding : $bldg"
                                    "\nBuilding Number : $bldgNo"
                                    "\nFloor  : $floor"
                                    "\nRoom   : $room"
                                    "\nService Day   : $serviceDay"
                                    "\nCustomer ID   : $custId";
                                Clipboard.setData(ClipboardData(text: text));
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Details copied')));
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.copy, size: 12, color: blue3F9D),
                                  sizedBoxWT5,
                                  Text_Widget(
                                      text: "Copy profile",
                                      fontSize: font11,
                                      color: blue3F9D),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          custCarePro.toggleCustomerDropdown(customer.id);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text_Widget(
                                text: custCarePro.isCustomerExpanded(customer.id)
                                    ? "View Less"
                                    : "View More",
                                fontSize: font11,
                                fontweight: wt500,
                                color: blue3F9D,
                              ),
                              Icon(
                                custCarePro.isCustomerExpanded(customer.id)
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: blue3F9D,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  //  sizedBoxHT20,
                  custCarePro.isCustomerExpanded(customer.id)
                      ? Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer ID",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.id ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Customer Code",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: (customer.customerCode == null ||
                                            customer.customerCode!.isEmpty)
                                        ? 'N/A'
                                        : customer.customerCode!,
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Phone Number",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.customerPhone ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Route",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.route_number ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Street Name",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.streetName ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Building Name",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.buildingName ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Room Number",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.roomNumber ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              sizedBoxWT40,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Weekly Average Consumption",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.weekly_consumption ?? '0',
                                    fontSize: font14,
                                    fontweight: wt700,
                                    color: blue8ED0,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "WhatsApp Number",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.custWhatsppNumber ?? '',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Service Day",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: Text_Widget(
                                      maxLine: 3,
                                      textOverflow: TextOverflow.ellipsis,
                                      text: (customer.deliveryDay is List &&
                                              customer.deliveryDay!.isNotEmpty)
                                          ? customer.deliveryDay!.join(', ')
                                          : 'N/A',
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Main Road",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.mainRoad ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Building Number",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.building_numbert ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Email ID",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.email ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              sizedBoxWT25,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer Prize",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:
                                        "${customer.customer_price ?? '0'} AED",
                                    fontSize: font14,
                                    fontweight: wt700,
                                    color: blue3F9D,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Emirates",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.region ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Location",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: Text_Widget(
                                      maxLine: 3,
                                      textOverflow: TextOverflow.ellipsis,
                                      text: customer.location ?? 'N/A',
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Landmark",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.landMark ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT15,
                                  Text_Widget(
                                    text: "Floor",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.floor ?? 'N/A',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(left: 10,right: 10,top: 5,bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: (customer.customerCode != null &&
                                            customer.customerCode!
                                                .trim()
                                                .isNotEmpty)
                                        ? "Customer Code"
                                        : "Customer ID",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: (customer.customerCode != null &&
                                            customer.customerCode!
                                                .trim()
                                                .isNotEmpty)
                                        ? customer.customerCode!
                                        : (customer.id ?? 'N/A'),
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Location",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: Text_Widget(
                                      textOverflow: TextOverflow.ellipsis,
                                      maxLine: 3,
                                      text: customer.location ?? 'N/A',
                                      fontSize: font10,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Building",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.buildingName ?? 'N/A',
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Building Number",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.building_numbert ?? 'N/A',
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Floor",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.floor ?? 'N/A',
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Room",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.roomNumber ?? 'N/A',
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "ROUTE",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: customer.route_number ?? 'N/A',
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Day",
                                    fontSize: font8,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    width: 250,
                                    child: Text_Widget(
                                      maxLine: 2,
                                      textOverflow: TextOverflow.ellipsis,
                                      text: (customer.deliveryDay is List &&
                                              customer.deliveryDay!.isNotEmpty)
                                          ? customer.deliveryDay!.map((day) {
                                              final dayStr =
                                                  day.toString().trim();
                                              if (dayStr.isEmpty) return '';
                                              final len = dayStr.length < 3
                                                  ? dayStr.length
                                                  : 3;
                                              final shortDay =
                                                  dayStr.substring(0, len);
                                              return shortDay[0].toUpperCase() +
                                                  shortDay
                                                      .substring(1)
                                                      .toLowerCase();
                                            }).join(', ')
                                          : 'N/A',
                                      fontSize: font10,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
