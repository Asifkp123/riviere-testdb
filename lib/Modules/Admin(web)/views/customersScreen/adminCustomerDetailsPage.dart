import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/EditCustomerProfileScreen/editCustomerDetails.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer App/Customer Controller/CustomerApp Controller.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../SalesManager/views/Customers/views/Customer HomeScreen/Customer Details/CustomerDetails_Activity.dart';
import '../../../Salesman/Dialogs/markVacation.dart';
import '../../../Salesman/Dialogs/serviceRequest_ForSM.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/ServiceAgreementForCustomerDetails.dart';
import '../../../Salesman/views/customerScreen/views/customerDetailsScreen/in_hand_product_for_salesman.dart';
import '../../../Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import '../../models/adminModels.dart';


class AdminCustomerDetailsScreenForSalesman extends StatelessWidget {
  final CustomerReportModel customerData;
  final bool? showEditButton;

  const AdminCustomerDetailsScreenForSalesman({
    super.key,
    this.showEditButton = false,
    required this.customerData,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var dashPro = Provider.of<DashboardScreenProviderForAdmin>(
      context,
      listen: false,
    );
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
         dashPro.closeCustomerDetailsScreen();
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<MainProvider>(builder: (context565, value, _) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0.5,
                      blurRadius: 1,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT10,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            sizedBoxHT10,
                            const CircleAvatar(
                              radius: 22,
                              backgroundColor: whiteFFFF,
                              backgroundImage:
                              AssetImage('assets/icons/person2_Icon.png'),
                            ),
                          ],
                        ),
                        sizedBoxWT10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: customerData.customerName,
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: customerData.customerPhone,
                              fontSize: font14,
                            ),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.person_2_outlined,
                                    color: blue3F9D,
                                    size: 12,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 2),
                                    child: Text_Widget(
                                      text: customerData.customerCategory,
                                      fontSize: font10,
                                      color: blue3F9D,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        showEditButton == true
                            ? IconTextButton_Widget(
                          image: 'assets/icons/edit_Icon.png',
                          label: 'Edit',
                          onPressed: () {
                            callNext(
                                EditCustomerProfileScreen(), context);
                          },
                          backgroundColor: blue8ED0,
                          iconColor: whiteFFFF,
                          width: 70,
                          height: 30,
                          borderRadius: 4,
                        )
                            : SizedBox(),
                      ],
                    ),

                    Row(
                      children: [
                        FittedBox(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                vertical: 11, horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: greyF4F5,
                            ),
                            child: Column(
                              children: [
                                Text_Widget(
                                    text: 'Customer Status', fontSize: font10),
                                sizedBoxHT3,
                                Text_Widget(
                                  text: customerData!.customerStatus,
                                  fontSize: font16,
                                  fontweight: wt700,
                                  color: greenCB00,
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                vertical: 11, horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: greyF4F5,
                            ),
                            child: Column(
                              children: [
                                Text_Widget(
                                    text: 'Weekly Average Consumption',
                                    fontSize: font10),
                                sizedBoxHT3,
                                Consumer<SalesExecutiveProvider>(
                                    builder: (context3,sxP,child) {
                                      return Text_Widget(
                                        text:
                                        sxP.customerAverageConsumption.toString(),
                                        fontSize: font16,
                                        fontweight: wt700,
                                        color: blue8ED0,
                                      );
                                    }
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Customer Price",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text:
                                "${customerData.customerPrice.toStringAsFixed(2)} AED",
                                fontSize: font14),
                          ],
                        ),
                        sizedBoxWT20,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Customer Code",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.customerCode.isNotEmpty
                                    ? customerData.customerCode
                                    : "Nil",
                                fontSize: font14),
                          ],
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () {
                                  print('map Button clicked');
                                  launchMaps(customerData.customerLat,
                                      customerData.customerLong);
                                },
                                child: Image.asset(
                                  'assets/mapButton.png',
                                  scale: 2.5,
                                ),
                              ),
                              sizedBoxWT20,
                              InkWell(
                                onTap: () {
                                  whatsappLaunch(
                                      number: customerData.customerPhone, message: '');
                                },
                                child: Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 2.5,
                                ),
                              ),
                              sizedBoxWT20,
                              InkWell(
                                onTap: () {
                                  launchUrl(
                                      Uri.parse("tel://${customerData.customerPhone}"));
                                },
                                child: Image.asset(
                                  'assets/callButton.png',
                                  scale: 2.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Text_Widget(
                        text: "DSR Bottles",
                        color: grey9B9B,
                        fontSize: font12),
                    sizedBoxHT5,
                    Text_Widget(
                        text: customerData.dsrBottles.toString(),
                        fontSize: font14),
                    sizedBoxHT10,                                          // <-- ADD block start
                    if (customerData.customerPhoneNumbers.isNotEmpty)
                      ...List.generate(
                        customerData.customerPhoneNumbers.length,
                            (i) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Phone Number ${i + 1}",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.customerPhoneNumbers[i],
                                fontSize: font14),
                          ],
                        ),
                      ),                                           // <-- ADD block end

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Building Name",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: customerData.buildingName,
                                  fontSize: font14),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Building Number",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: customerData.buildingNumber.isNotEmpty
                                      ? customerData.buildingNumber
                                      : "-",
                                  fontSize: font14),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        const Expanded(child: SizedBox.shrink()),
                        const SizedBox(width: 20),
                        const Expanded(child: SizedBox.shrink()),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Region",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.region, fontSize: font14),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Route",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.route, fontSize: font14),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Floor",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.floor, fontSize: font14),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Room Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.roomNumber,
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "FOC",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.foc.isNotEmpty ? customerData.foc : "Nil",
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Marketing FOC",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.mFoc.isNotEmpty ? customerData.mFoc : "Nil",
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Joined Date",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.joinedDate != null
                                        ? outputDateFormat.format(customerData.joinedDate!)
                                        : (customerData.addedDate != null
                                            ? outputDateFormat.format(customerData.addedDate!)
                                            : "Nil"),
                                    fontSize: font14),
                                if (customerData.customerStatus.trim().toLowerCase() == "inactive") ...[
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Inactive date",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: customerData.inactiveDate != null
                                          ? outputDateFormat.format(customerData.inactiveDate!)
                                          : "Nil",
                                      fontSize: font14),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Added By Staff",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.addedBy.isNotEmpty
                                        ? customerData.addedBy
                                        : (customerData.salesman.isNotEmpty
                                            ? customerData.salesman
                                            : "Nil"),
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,

                    // Expanded content
                    if (value.isExpanded)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Service Day",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text:
                                        customerData.serviceDay.join(', '),
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  // mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Customer ID",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: customerData.customerId,
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 20),
                              const Expanded(child: SizedBox.shrink()),
                              const SizedBox(width: 20),
                              const Expanded(child: SizedBox.shrink()),
                            ],
                          ),
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Whatsapp",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.whatsappNumber,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Next Service Date",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Consumer<CustomerProvider>(
                                        builder: (context,custPro,child) {
                                          return Text_Widget(
                                              text:custPro.nextDateString, fontSize: font14);
                                        }
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 20),
                              const Expanded(child: SizedBox.shrink()),
                              const SizedBox(width: 20),
                              const Expanded(child: SizedBox.shrink()),
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Email ID",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: customerData.email.isEmpty
                                  ? "Nil"
                                  : customerData.email,
                              fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: customerData.location.isNotEmpty
                                  ? customerData.location
                                  : "Nil",
                              fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Map Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          InkWell(
                            onTap: () {
                              final bLoc = customerData.buildingLocation;
                              if (bLoc.isNotEmpty && bLoc != 'Nil') {
                                openGoogleMapsLocation(bLoc);
                              } else if (customerData.customerLat != 0.0 &&
                                  customerData.customerLong != 0.0) {
                                launchMaps(customerData.customerLat,
                                    customerData.customerLong);
                              }
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text_Widget(
                                      text: customerData.buildingLocation.isNotEmpty
                                          ? customerData.buildingLocation
                                          : (customerData.customerLat != 0.0 &&
                                                  customerData.customerLong != 0.0
                                              ? "${customerData.customerLat}, ${customerData.customerLong}"
                                              : "Nil"),
                                      fontSize: font14),
                                ),
                                if (customerData.buildingLocation.isNotEmpty ||
                                    (customerData.customerLat != 0.0 &&
                                        customerData.customerLong != 0.0)) ...[
                                  const SizedBox(width: 4),
                                  const Icon(Icons.open_in_new,
                                      size: 14, color: Color(0xFF3F9DD1)),
                                ],
                              ],
                            ),
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Street Name",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text:customerData.street.isNotEmpty? customerData.street:"Nil", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Main Road",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: customerData.road.isNotEmpty?customerData.road :'Nil', fontSize: font14),
                          Consumer<AdminProvider>(
                            builder: (context, adminPro, _) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Salesman",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          adminPro.isLoadingCustomerDetailsStaff
                                              ? const SizedBox(
                                                  height: 16,
                                                  width: 16,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                  ),
                                                )
                                              : Text_Widget(
                                                  text: adminPro
                                                          .customerDetailsSalesman
                                                          .isNotEmpty
                                                      ? adminPro
                                                          .customerDetailsSalesman
                                                      : "Nil",
                                                  fontSize: font14),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  Expanded(
                                    child: SizedBox(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Sales Executive",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          adminPro.isLoadingCustomerDetailsStaff
                                              ? const SizedBox(
                                                  height: 16,
                                                  width: 16,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                  ),
                                                )
                                              : Text_Widget(
                                                  text: adminPro
                                                          .customerDetailsSalesExecutive
                                                          .isNotEmpty
                                                      ? adminPro
                                                          .customerDetailsSalesExecutive
                                                      : "Nil",
                                                  fontSize: font14),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  const Expanded(child: SizedBox.shrink()),
                                  const SizedBox(width: 20),
                                  const Expanded(child: SizedBox.shrink()),
                                ],
                              );
                            },
                          ),
                          sizedBoxHT10,
                          // Text_Widget(
                          //     text: "Previous Supplier",
                          //     color: grey9B9B,
                          //     fontSize: font12),
                          // sizedBoxHT5,
                          // Text_Widget(
                          //     text: customerData..isEmpty?'Nil':customerData.previousSupplier,
                          //     fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Remarks",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: customerData.remark.isEmpty?'Nil':customerData.remark, fontSize: font14),
                        ],
                      ),

                    InkWell(
                      onTap: () {
                        value.toggle(); // Toggle function from provider
                      },
                      child: Container(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(5),
                          width: width / 1.2,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: greyF4F5,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: value.isExpanded
                                    ? 'View Less'
                                    : 'View More',
                                fontSize: font16,
                                color: blue3F9D,
                              ),
                            ],
                          )),
                    ),
                  ],
                ),
              );
            }),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Consumer<CustomerDetailsProvider>(
                              builder: (context25,customerPro,child) {
                                return InkWell(
                                  onTap: () {
                                    print("testttt");
                                    DateTime day = DateTime.now();
                                    DateTime firstDate = DateTime(
                                      day.subtract(const Duration(days: 180)).year,
                                      day.subtract(const Duration(days: 180)).month,
                                      day.subtract(const Duration(days: 180)).day,
                                    );
                                    // DateTime firstDate =
                                    //     DateTime(day.year, day.month, day.day);
                                    DateTime endDate = DateTime(
                                        day.year, day.month, day.day, 23, 59, 59, 999);
                                    customerPro.defaultSalesDate(firstDate,endDate);
                                    customerPro.fetchCustomerActivities(customerData!.customerId,startDate: firstDate,endDate: endDate);
                                    callNext( CustomerDetailsActivity(from: "8888888",customerId: customerData!.customerId,), context);
    
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(14)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Activity',
                                          fontSize: 14,
                                          fontweight: wt400,
                                        ),
                                        const Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size: 18,
                                          color: black454F,
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              }
                          )),
                      sizedBoxWT10,
                      Expanded(
                          child: Consumer<CustomerDetailsProvider>(
                              builder: (context25,customerPro,child) {
                                return InkWell(
                                  onTap: () {
                                    DateTime day = DateTime.now();
                                    DateTime firstDate = DateTime(
                                      day.subtract(const Duration(days: 180)).year,
                                      day.subtract(const Duration(days: 180)).month,
                                      day.subtract(const Duration(days: 180)).day,
                                    );
                                    // DateTime firstDate = DateTime(day.year, day.month, day.day);
                                    DateTime endDate = DateTime(day.year, day.month-1, day.day, 23, 59, 59, 999);
                                    // CT1745991290047
                                    customerPro.defaultSalesDate(firstDate,endDate);
                                    customerPro.fetchSalesForCustomer(customerData!.customerId,firstDate,endDate);
                                    callNext(SalesScreenForSalesman(customerId: customerData!.customerId,), context);
                                  },
                                  // callNext(const CustomerDetailsSales(), context);
    
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(14)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Sales',
                                          fontSize: 14,
                                          fontweight: wt400,
                                        ),
                                        const Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size: 18,
                                          color: black454F,
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              }
                          ))
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                          child: Consumer<CustomerDetailsProvider>(
                              builder: (context25, customerPro, child) {
                                return InkWell(
                                  onTap: () {
                                    customerPro.loadInHandProductData(customerData.customerId);
                                    callNext(const InHandProductForSalesman(), context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(14)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'In Hand Products',
                                          fontSize: 14,
                                          fontweight: wt400,
                                        ),
                                        const Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size: 18,
                                          color: black454F,
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              }
                          )),
                      sizedBoxWT10,
                      Expanded(
                          child: Consumer<ServiceAgreementProviderForSalesMan>(
                              builder: (context55, serviceProvider, child) {
                                return InkWell(
                                  onTap: () {
                                    serviceProvider.fetchServiceAgreementsForCustomer(
                                        customerData.customerId, "NEW");
                                    callNext(
                                        ServiceAgreementsScreenCustomerDetails(
                                          customerId: customerData.customerId,
                                        ),
                                        context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(14)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Service Agreements',
                                          fontSize: 14,
                                          fontweight: wt400,
                                        ),
                                        const Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size: 18,
                                          color: black454F,
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              }
                          ))
                    ],
                  ),
                ],
              ),
            ),
            sizedBoxHT10,
          ],
        ),
      ),
    );
  }
}
