import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../../SalesManager/modalClass/discountProductModelClass.dart';
import '../../../../Salesman/views/customerScreen/widgets/customerSalesDetails_screen.dart';
import '../../../models/customerDetailsModel.dart';
import '../view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';

class EnquiryCustomerDetailsScreen extends StatefulWidget {
  String callType,
      userId,
      userName,
      userPhone,
      region,
      regionId,
      fromWhere,
      fromTasks,
      taskId;
  final String? acknowledgmentStatus;
  final CustomerDetailsModel customerData;
  EnquiryCustomerDetailsScreen(
      {super.key,
      required this.callType,
      required this.userId,
      required this.userName,
      required this.userPhone,
      required this.region,
      required this.regionId,
      required this.fromWhere,
      required this.fromTasks,
      required this.taskId,
      required this.customerData,
      this.acknowledgmentStatus});

  @override
  State<EnquiryCustomerDetailsScreen> createState() =>
      _EnquiryCustomerDetailsScreenState();
}

class _EnquiryCustomerDetailsScreenState
    extends State<EnquiryCustomerDetailsScreen> {
  @override
  void initState() {
    super.initState();
    print("OneTimeCustomer Status: ${widget.customerData.oneTimeCustomer}");
    print(
        "sasasasasasa StatusSSSSSSSSSSSSSSSSSSSS: ${widget.customerData.enquiryId}");
    print("sasasasasasa Status: ${widget.fromWhere}");
    print("sasasasasasa Status: ${widget.fromTasks}");
    print("sasasasasasa Status: ${widget.callType}");
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      print("initState EnquiryCustomerDetailsScreen reached");
      final provider =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      provider.fetchPetBottlesAndAccessories(widget.region);
      provider.fetchPetBottleFocStatus(widget.customerData.customerId,
          enquiryId: widget.customerData.enquiryId);
      provider
          .fetchPetBottleDiscountByCustomerId(widget.customerData.customerId);
      provider.fetchLocation(widget.customerData.route, widget.region);
      provider.fetchBuildings(widget.region, widget.customerData.route, '',
          fromLoc: true);
      log("Region Id ${widget.region}");
    });
  }

  void _showCancelConfirmationDialog(
      BuildContext context, SalesExecutiveProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm Cancel"),
        content: const Text("Are you sure you want to cancel this enquiry?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              provider.cancelEnquiry(widget.customerData.enquiryId);
            },
            child: const Text("Yes", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb = width > 600;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        backgroundColor: whiteFFFF,
        title: 'Customer Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context56, value, child) {
                return InkWell(
                  onTap: () {
                    value.toggle(); // Toggle function from provider
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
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
                            const Column(
                              children: [
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor: whiteFFFF,
                                  backgroundImage: AssetImage(
                                      'assets/icons/person2_Icon.png'),
                                ),
                              ],
                            ),
                            sizedBoxWT10,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: widget
                                                  .customerData.customerName,
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                            Text_Widget(
                                              text: widget
                                                  .customerData.customerPhone,
                                              fontSize: font14,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Visibility(
                                        visible: widget.fromWhere !=
                                                'BRANCH_MANAGER' &&
                                            widget.customerData.orderStatus !=
                                                "CANCEL",
                                        child: Consumer<SalesExecutiveProvider>(
                                            builder:
                                                (context2, provider, child) {
                                          return provider.editIsProcessing
                                              ? const Padding(
                                                  padding: EdgeInsets.all(10),
                                                  child: SizedBox(
                                                      height: 16,
                                                      width: 16,
                                                      child:
                                                          CircularProgressIndicator(
                                                        color: blue0DED,
                                                      )),
                                                )
                                              : IconTextButton_Widget(
                                                  image:
                                                      'assets/icons/edit_Icon.png',
                                                  label: 'Edit',
                                                  onPressed: () async {
                                                    if (provider
                                                        .editIsProcessing) {
                                                      showCustomSnackBar(
                                                          context);
                                                      return; // Exit if already processing
                                                    }
                                                    provider.setProcessing(
                                                        true); // Set the flag to true
                                                    try {
                                                      provider
                                                          .clearAddEnquiryControllers();
                                                      provider
                                                          .setCustomerWaterPrice(
                                                              widget
                                                                  .customerData
                                                                  .customerPrice);
                                                      await provider
                                                          .fetchWaterPriceByRegion(
                                                              regionName: widget
                                                                  .region);
                                                      await provider
                                                          .fetchLocation(
                                                              provider
                                                                  .selectedRoute,
                                                              widget.region);
                                                      print("fffffff");
                                                      await provider
                                                          .fetchBuildings(
                                                              widget.region,
                                                              provider
                                                                  .selectedRoute,
                                                              '',
                                                              fromLoc: true);
                                                      await provider
                                                          .fetchSuppliers();
                                                      final prefs =
                                                          await SharedPreferences
                                                              .getInstance();
                                                      String jobRole =
                                                          prefs.getString(
                                                                  'job_role') ??
                                                              '';
                                                      CustomerDetailsModel?
                                                          customerDetailsModel;
                                                      if (widget.callType == "EXISTING CUSTOMER" ||
                                                          widget.callType ==
                                                              "EXISTING_CUSTOMER" ||
                                                          widget.callType ==
                                                              "NEW_CONNECTION") {
                                                        CustomerDetailsModel?
                                                            fetched =
                                                            await provider
                                                                .getCustomerDetailsFromCustomers(widget
                                                                    .customerData
                                                                    .customerId);
                                                        if (fetched == null) {
                                                          final targetId = widget
                                                                  .customerData
                                                                  .enquiryId
                                                                  .isNotEmpty
                                                              ? widget
                                                                  .customerData
                                                                  .enquiryId
                                                              : (widget.taskId
                                                                      .isNotEmpty
                                                                  ? widget
                                                                      .taskId
                                                                  : widget
                                                                      .customerData
                                                                      .customerId);
                                                          fetched = await provider
                                                              .getCustomerDetailsFromEnquiriesDepositPrice(
                                                                  targetId);
                                                          if (fetched == null &&
                                                              widget.taskId
                                                                  .isNotEmpty) {
                                                            fetched = await provider
                                                                .getCustomerDetailsFromEnquiriesDepositPrice(
                                                                    widget
                                                                        .taskId);
                                                          }
                                                          if (fetched == null &&
                                                              widget
                                                                  .customerData
                                                                  .customerId
                                                                  .isNotEmpty) {
                                                            fetched = await provider
                                                                .getCustomerDetailsFromEnquiriesDepositPrice(widget
                                                                    .customerData
                                                                    .customerId);
                                                          }
                                                        }
                                                        customerDetailsModel =
                                                            fetched;
                                                      } else {
                                                        customerDetailsModel =
                                                            await provider
                                                                .getCustomerDetailsFromEnquiriesDepositPrice(widget
                                                                    .customerData
                                                                    .enquiryId);
                                                      }
                                                      if (customerDetailsModel !=
                                                          null) {
                                                        final updatedCustomerData =
                                                            customerDetailsModel
                                                                .copyWith(
                                                          agreementID: widget
                                                              .customerData
                                                              .agreementID,
                                                          name: widget
                                                              .customerData
                                                              .customerName,
                                                          phone: widget
                                                              .customerData
                                                              .customerPhone,
                                                          route: widget
                                                              .customerData
                                                              .route,
                                                          buildingName: widget
                                                              .customerData
                                                              .buildingName,
                                                          buildingNumber: widget
                                                              .customerData
                                                              .buildingNumber,
                                                          floor: widget
                                                              .customerData
                                                              .floor,
                                                          roomNumber: widget
                                                              .customerData
                                                              .roomNumber,
                                                          customerPrice: widget
                                                              .customerData
                                                              .customerPrice,
                                                          buildingLocation: widget
                                                              .customerData
                                                              .buildingLocation,
                                                          location: widget
                                                              .customerData
                                                              .location,
                                                          mainRoad: widget
                                                              .customerData
                                                              .mainRoad,
                                                          streetName: widget
                                                              .customerData
                                                              .streetName,
                                                          whatsappNumber: widget
                                                              .customerData
                                                              .whatsappNumber,
                                                          email: widget
                                                              .customerData
                                                              .email,
                                                          remarks: widget
                                                              .customerData
                                                              .remarks,
                                                          latitude: (widget
                                                                      .customerData
                                                                      .latitude !=
                                                                  0)
                                                              ? widget
                                                                  .customerData
                                                                  .latitude
                                                              : (parseLatLngFromUrlOrText(widget
                                                                          .customerData
                                                                          .buildingLocation)
                                                                      ?.latitude ??
                                                                  customerDetailsModel
                                                                      .latitude),
                                                          longitude: (widget
                                                                      .customerData
                                                                      .longitude !=
                                                                  0)
                                                              ? widget
                                                                  .customerData
                                                                  .longitude
                                                              : (parseLatLngFromUrlOrText(widget
                                                                          .customerData
                                                                          .buildingLocation)
                                                                      ?.longitude ??
                                                                  customerDetailsModel
                                                                      .longitude),
                                                          landMark: widget
                                                              .customerData
                                                              .landMark,
                                                          classification: widget
                                                              .customerData
                                                              .classification,
                                                          customerStatus: widget
                                                              .customerData
                                                              .customerStatus,
                                                          serviceDay: widget
                                                              .customerData
                                                              .serviceDay,
                                                        );

                                                        provider.initializeControllers(
                                                            updatedCustomerData);
                                                        callNext(
                                                          EnquiryButtonTabScreen(
                                                            callType:
                                                                widget.callType,
                                                            userId:
                                                                widget.userId,
                                                            userName:
                                                                widget.userName,
                                                            userPhone: widget
                                                                .userPhone,
                                                            customerPhone:
                                                                updatedCustomerData
                                                                    .customerPhone,
                                                            region:
                                                                widget.region,
                                                            regionId:
                                                                widget.regionId,
                                                            fromWhere: 'EDIT',
                                                            enquiryId:
                                                                updatedCustomerData
                                                                    .enquiryId,
                                                            userJobRole:
                                                                jobRole,
                                                            taskId:
                                                                widget.taskId,
                                                            isFromTask: widget
                                                                    .fromTasks ==
                                                                "YES",
                                                            customerId:
                                                                updatedCustomerData
                                                                    .customerId,
                                                            logId: '',
                                                            isFromCustReq:
                                                                false,
                                                            acknowledgmentStatus:
                                                                widget.acknowledgmentStatus ??
                                                                    provider
                                                                        .taskAcknowledgmentStatus,
                                                          ),
                                                          context,
                                                        );
                                                      } else {
                                                        print(
                                                            'Customer details not found');
                                                      }
                                                    } catch (e) {
                                                      print(
                                                          'Error occurred: $e');
                                                    } finally {
                                                      provider.setProcessing(
                                                          false); // Reset the flag after processing is done
                                                    }
                                                    // callNext(EditCustomerProfileScreen(), context);
                                                  },
                                                  backgroundColor: blue8ED0,
                                                  iconColor: whiteFFFF,
                                                  width: isWeb ? 80 : 70,
                                                  height: isWeb ? 40 : 30,
                                                  borderRadius: isWeb ? 6 : 4,
                                                );
                                        }),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: isWeb ? 8 : 0,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 5),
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
                                          padding:
                                              const EdgeInsets.only(left: 2),
                                          child: Text_Widget(
                                            text: widget
                                                .customerData.classification,
                                            fontSize: font10,
                                            color: blue3F9D,
                                          ),
                                        ),
                                        widget.customerData
                                                    .isPetBottleCustomer ==
                                                'YES'
                                            ? sizedBoxWT3
                                            : SizedBox(),
                                        widget.customerData
                                                    .isPetBottleCustomer ==
                                                'YES'
                                            ? Image.asset(
                                                'assets/petBottles/petBottleCustomerIcon.png',
                                                scale: 29,
                                              )
                                            : SizedBox(),
                                        widget.customerData.customerTaxCategory!
                                                .isNotEmpty
                                            ? Container(
                                                margin: const EdgeInsets.only(
                                                    left: 10),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5,
                                                        horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  color: const Color.fromARGB(
                                                      125, 244, 244, 245),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  children: [
                                                    Image.asset(
                                                      "assets/icons/tax.png",
                                                      scale: 33,
                                                      color: blue3F9D,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: widget.customerData
                                                                  .customerTaxCategory ==
                                                              "EXCLUDING"
                                                          ? "EXCL VAT"
                                                          : widget.customerData
                                                                      .customerTaxCategory ==
                                                                  "INCLUDING"
                                                              ? "INC VAT"
                                                              : "",
                                                      fontSize: font10,
                                                      color: blue3F9D,
                                                    ),
                                                  ],
                                                ),
                                              )
                                            : const SizedBox.shrink(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // const Spacer(),
                          ],
                        ),

                        sizedBoxHT10,
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Region",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: widget.customerData.region,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  if (widget.customerData.isPetBottleCustomer ==
                                      'YES') ...[
                                    Image.asset(
                                      'assets/petBottles/petBottleCustomerIcon.png',
                                      scale: 29,
                                    ),
                                    sizedBoxWT5,
                                  ],
                                  InkWell(
                                    onTap: () {
                                      print('map Button clicked');
                                      launchMaps(widget.customerData.latitude,
                                          widget.customerData.longitude);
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
                                          number:
                                              widget.customerData.customerPhone,
                                          message: '');
                                    },
                                    child: Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.5,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      launchUrl(Uri.parse(
                                          "tel://${widget.customerData.customerPhone}"));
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Route",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: widget.customerData.route,
                                fontSize: font14),
                          ],
                        ),
                        sizedBoxHT10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: widget.customerData.location.isNotEmpty
                                    ? widget.customerData.location
                                    : 'Nil',
                                fontSize: font14),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: width / 2.5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "Building Name",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: widget.customerData.buildingName,
                                      fontSize: font14),
                                ],
                              ),
                            ),
                            sizedBoxWT14,
                            SizedBox(
                              width: width / 2.5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                      text: "Building Number",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: widget.customerData.buildingNumber,
                                      fontSize: font14),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Floor",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.floor,
                                    fontSize: font14),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text_Widget(
                                    text: "Room Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget
                                            .customerData.roomNumber.isNotEmpty
                                        ? widget.customerData.roomNumber
                                        : 'Nil',
                                    fontSize: font14),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Building Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            InkWell(
                              onTap: () {
                                final bLoc =
                                    widget.customerData.buildingLocation;
                                if (isGoogleMapsUrl(bLoc)) {
                                  openGoogleMapsLocation(bLoc);
                                }
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text_Widget(
                                        text: widget.customerData
                                                .buildingLocation.isNotEmpty
                                            ? widget
                                                .customerData.buildingLocation
                                            : 'Nil',
                                        fontSize: font14),
                                  ),
                                  if (isGoogleMapsUrl(widget
                                      .customerData.buildingLocation)) ...[
                                    const SizedBox(width: 4),
                                    const Icon(Icons.open_in_new,
                                        size: 14, color: Color(0xFF3F9DD1)),
                                  ],
                                ],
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Phone Number",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Text_Widget(
                                                text: widget
                                                    .customerData.customerPhone,
                                                fontSize: font14),
                                          ),
                                          const SizedBox(width: 6),
                                          InkWell(
                                            onTap: () {
                                              Clipboard.setData(ClipboardData(
                                                  text: widget.customerData
                                                      .customerPhone));
                                              Fluttertoast.showToast(
                                                msg: "Phone Number copied",
                                                toastLength: Toast.LENGTH_SHORT,
                                                gravity: ToastGravity.BOTTOM,
                                              );
                                            },
                                            child: const Icon(
                                              Icons.copy_rounded,
                                              size: 16,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  if (widget.customerData.customerPhoneNumbers
                                          .length >
                                      1)
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text_Widget(
                                            text: "Secondary Number",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: widget.customerData
                                                .customerPhoneNumbers[1],
                                            fontSize: font14),
                                      ],
                                    ),
                                ],
                              ),
                              if (widget.customerData.customerPhoneNumbers
                                      .length >
                                  2) ...[
                                sizedBoxHT10,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: widget
                                      .customerData.customerPhoneNumbers
                                      .asMap()
                                      .entries
                                      .where((entry) => entry.key > 1)
                                      .map((entry) {
                                    final index = entry.key;
                                    final number = entry.value;
                                    final label = index == 2
                                        ? "Third Mobile Number"
                                        : index == 3
                                            ? "Fourth Mobile Number"
                                            : "Mobile Number ${index + 1}";

                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: label,
                                          fontSize: font12,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: number,
                                          fontSize: font14,
                                        ),
                                        sizedBoxHT10,
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ],
                              sizedBoxHT10,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "WhatsApp Number",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: widget.customerData.whatsappNumber,
                                      fontSize: font14),
                                ],
                              ),
                              sizedBoxHT10,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "Email ID",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: widget.customerData.email.isNotEmpty
                                          ? widget.customerData.email
                                          : 'Nil',
                                      fontSize: font14),
                                ],
                              ),
                              sizedBoxHT10,
                              widget.customerData.trnNumber.isEmpty
                                  ? const SizedBox.shrink()
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "TR Number",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: widget.customerData.trnNumber,
                                            fontSize: font14),
                                        sizedBoxHT10,
                                      ],
                                    ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "Delivery",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: widget.customerData.serviceDay
                                              .isNotEmpty
                                          ? widget.customerData.serviceDay
                                              .map((day) {
                                              final s = day.toString();
                                              return s.length >= 3
                                                  ? s.substring(0, 3)
                                                  : s;
                                            }).join(", ")
                                          : 'Nil',
                                      fontSize: font14),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Street Name",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: widget.customerData.streetName
                                                  .isNotEmpty
                                              ? widget.customerData.streetName
                                              : 'Nil',
                                          fontSize: font14),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "Landmark",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: widget.customerData.landMark
                                                  .isNotEmpty
                                              ? widget.customerData.landMark
                                              : 'Nil',
                                          fontSize: font14),
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Main Road",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: widget.customerData.mainRoad
                                                  .isNotEmpty
                                              ? widget.customerData.mainRoad
                                              : 'Nil',
                                          fontSize: font14),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "1 Bottle Price",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text:
                                              "${widget.customerData.customerPrice.toStringAsFixed(2)} AED",
                                          fontSize: font14),
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Required Bottles",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: widget
                                              .customerData.requiredBottles
                                              .toString(),
                                          fontSize: font14),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "Previous Supplier",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: widget.customerData
                                                  .previousSupplier.isNotEmpty
                                              ? widget
                                                  .customerData.previousSupplier
                                              : 'Nil',
                                          fontSize: font14),
                                    ],
                                  ),
                                ],
                              ),
                              if (widget.customerData.classification ==
                                  "Watchman") ...[
                                sizedBoxHT10,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: "Required FOC Bottles",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                      text: widget.customerData
                                                  .approvedFocBottles !=
                                              0
                                          ? widget
                                              .customerData.approvedFocBottles
                                              .toString()
                                          : widget.customerData.focBottlesCount
                                              .toString(),
                                      fontSize: font14,
                                    ),
                                  ],
                                ),
                              ],
                              if ((widget.customerData
                                              .marketingFocBottlesCount ??
                                          0) >
                                      0 ||
                                  (widget.customerData
                                              .approvedMarketingFocBottles ??
                                          0) >
                                      0) ...[
                                sizedBoxHT10,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: "Marketing FOC",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                      text: (widget.customerData
                                                      .approvedMarketingFocBottles ??
                                                  0) !=
                                              0
                                          ? widget.customerData
                                              .approvedMarketingFocBottles
                                              .toString()
                                          : widget.customerData
                                              .marketingFocBottlesCount
                                              .toString(),
                                      fontSize: font14,
                                    ),
                                  ],
                                ),
                              ],
                              if (widget.customerData.classification ==
                                  "Corporate Customer") ...[
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "Credit Customer",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: widget
                                                .customerData.isCreditCustomer,
                                            fontSize: font14),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text_Widget(
                                            text: "Credit limit",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: widget.customerData
                                                    .creditLimit.isNotEmpty
                                                ? widget
                                                    .customerData.creditLimit
                                                : '0',
                                            fontSize: font14),
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "Payment Mode",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text:
                                                widget.customerData.paymentMode,
                                            fontSize: font14),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text_Widget(
                                            text: "Payment Term",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text:
                                                widget.customerData.paymentTerm,
                                            fontSize: font14),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Current Price",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: widget.customerData
                                                      .currentPrice !=
                                                  0
                                              ? widget.customerData.currentPrice
                                                  .toStringAsFixed(1)
                                              : 'Nil',
                                          fontSize: font14),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "FollowUp Date",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Consumer<SalesExecutiveProvider>(builder:
                                          (context23, provider, child) {
                                        return Text_Widget(
                                            text: provider.outputDateFormat
                                                .format(widget.customerData
                                                        .followUpDate ??
                                                    DateTime.now()),
                                            fontSize: font14);
                                      }),
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "Remarks",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text:
                                          widget.customerData.remarks.isNotEmpty
                                              ? widget.customerData.remarks
                                              : 'Nil',
                                      fontSize: font14),
                                ],
                              ),
                            ],
                          ),

                        InkWell(
                          onTap: () {
                            value.toggle(); // Toggle function from provider
                          },
                          child: Container(
                              margin: const EdgeInsets.only(top: 8, bottom: 8),
                              padding: const EdgeInsets.all(4),
                              // width: width / 1.1,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: blueF3FF,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      Icon(
                                        Icons.keyboard_arrow_up_outlined,
                                        color: blue3F9D,
                                        size: isWeb ? 12 : 10,
                                      ),
                                      Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: blue3F9D,
                                        size: isWeb ? 12 : 10,
                                      ),
                                    ],
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: value.isExpanded
                                        ? 'View Less'
                                        : 'View More',
                                    fontSize: isWeb ? font13 : font11,
                                    color: blue3F9D,
                                    fontweight: wt500,
                                  ),
                                ],
                              )),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              if (widget.fromTasks != "YES" &&
                  widget.fromWhere != 'BRANCH_MANAGER')
                Column(
                  children: [
                    if (widget.fromWhere != "ENQUIRY")
                      Column(
                        children: [
                          widget.fromWhere == "UPDATE"
                              ? Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.center,
                                        child: Text_Widget(
                                          text: " Update Next Follow-Up",
                                          fontSize: font15,
                                          fontweight: wt600,
                                        ),
                                      ),
                                      sizedBoxHT15,
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
                                        child: Text_Widget(
                                          text: "Next Follow Up Date",
                                          color: grey5454,
                                          fontSize: font14,
                                          fontweight: wt400,
                                        ),
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Consumer<SalesExecutiveProvider>(
                                              builder:
                                                  (context24, provider, child) {
                                            return TextFormField(
                                              readOnly: true,
                                              onTap: () =>
                                                  provider.followupPickDate(
                                                      context, DateTime.now()),
                                              controller: provider
                                                  .enquiryCustomerFollowUpDateCt, //
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14),
                                              decoration: InputDecoration(
                                                fillColor: Colors.grey[200],
                                                filled: true,
                                                hintText: provider
                                                        .enquiryCustomerFollowUpDateCt
                                                        .text
                                                        .isNotEmpty
                                                    ? provider
                                                        .enquiryCustomerFollowUpDateCt
                                                        .text
                                                    : 'Select Date',
                                                suffixIcon: const Icon(
                                                  Icons.calendar_month_outlined,
                                                  color: Colors.black,
                                                ),
                                                border: OutlineInputBorder(
                                                  borderSide: BorderSide.none,
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
                                        child: Text_Widget(
                                          text: "Remark",
                                          color: grey5454,
                                          fontSize: font14,
                                          fontweight: wt400,
                                        ),
                                      ),
                                      Consumer<SalesExecutiveProvider>(builder:
                                          (context23, provider, child) {
                                        return TextField(
                                          controller:
                                              provider.enquiryCustomerRemarkCt,
                                          keyboardType: TextInputType.multiline,
                                          maxLines: null,
                                          decoration: InputDecoration(
                                            fillColor: whiteF4F4,
                                            filled: true,
                                            hintStyle: TextStyle(
                                                color: grey5454,
                                                fontSize: 14,
                                                fontWeight: wt400),
                                            hintText: ' Remark',
                                            border: OutlineInputBorder(
                                                borderSide: BorderSide.none,
                                                borderRadius:
                                                    BorderRadius.circular(14)),
                                          ),
                                        );
                                      }),
                                      sizedBoxHT10,
                                      Row(
                                        children: [
                                          Expanded(child:
                                              Consumer<SalesExecutiveProvider>(
                                                  builder: (context24, provider,
                                                      child) {
                                            return SecondaryButton_Widget(
                                                text: 'Clear',
                                                onPressed: () {
                                                  provider
                                                      .clearPickUpControllers();
                                                });
                                          })),
                                          sizedBoxWT10,
                                          Expanded(child:
                                              Consumer<SalesExecutiveProvider>(
                                                  builder: (context24, provider,
                                                      child) {
                                            return PrimaryButton_Widget(
                                                text: 'Update',
                                                onPressed: () {
                                                  if (provider
                                                      .enquiryCustomerFollowUpDateCt
                                                      .text
                                                      .isNotEmpty) {
                                                    provider
                                                        .updateFollowUpHistory(
                                                            widget.customerData,
                                                            context);
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                          backgroundColor:
                                                              Colors.red,
                                                          content: Text(
                                                              'Please select date')),
                                                    );
                                                  }
                                                });
                                          }))
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              : Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16),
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
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Align(
                                        alignment: Alignment.center,
                                        child: Text(
                                          "Edit Follow-Up",
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 15),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
                                        child: Text(
                                          "Next Up Date",
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Consumer<SalesExecutiveProvider>(
                                        builder: (context45, provider, child) {
                                          return TextFormField(
                                            readOnly: true,
                                            onTap: () =>
                                                provider.followupPickDate(
                                                    context,
                                                    widget.customerData!
                                                        .followUpDate),
                                            controller: provider
                                                .enquiryCustomerFollowUpDateCt,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14,
                                            ),
                                            decoration: InputDecoration(
                                              fillColor: Colors.grey.shade100,
                                              filled: true,
                                              hintText: 'Select Date',
                                              suffixIcon: InkWell(
                                                onTap: () =>
                                                    provider.followupPickDate(
                                                        context,
                                                        widget.customerData!
                                                            .followUpDate),
                                                child: const Icon(
                                                  Icons.calendar_month_outlined,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide.none,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 10),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
                                        child: Text(
                                          "Remark",
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Consumer<SalesExecutiveProvider>(builder:
                                          (context58, provider, child) {
                                        return TextField(
                                          controller:
                                              provider.enquiryCustomerRemarkCt,
                                          decoration: InputDecoration(
                                            fillColor: Colors.grey.shade100,
                                            filled: true,
                                            hintStyle: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            hintText: 'Remark',
                                            border: OutlineInputBorder(
                                              borderSide: BorderSide.none,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                          ),
                                        );
                                      }),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Expanded(
                                              child: SecondaryButton_Widget(
                                                  text: 'Cancel',
                                                  onPressed: () {
                                                    back(context);
                                                  })),
                                          sizedBoxWT10,
                                          Expanded(child:
                                              Consumer<SalesExecutiveProvider>(
                                                  builder: (context234,
                                                      provider, child) {
                                            return PrimaryButton_Widget(
                                                text: 'Update',
                                                onPressed: () {
                                                  if (provider
                                                      .enquiryCustomerFollowUpDateCt
                                                      .text
                                                      .isNotEmpty) {
                                                    // provider.updateNextFollowUpDate(enquiryId,context);
                                                    provider
                                                        .editNextFollowUpDate(
                                                            widget.customerData!
                                                                .enquiryId,
                                                            context);

                                                    back(context);
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .clearSnackBars();
                                                    final screenHeight =
                                                        MediaQuery.of(context)
                                                            .size
                                                            .height;
                                                    final safeBottomMargin =
                                                        screenHeight * 0.7;
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        duration:
                                                            const Duration(
                                                                seconds: 3),
                                                        content: const Text(
                                                          'Please pick date',
                                                          style: TextStyle(
                                                              fontSize: 15),
                                                        ),
                                                        backgroundColor:
                                                            Colors.red,
                                                        dismissDirection:
                                                            DismissDirection.up,
                                                        behavior:
                                                            SnackBarBehavior
                                                                .floating,
                                                        margin: EdgeInsets.only(
                                                          bottom:
                                                              safeBottomMargin,
                                                          left: 10,
                                                          right: 10,
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                });
                                          }))
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                        ],
                      ),
                    // if(customerData.classification=="Watchman"||customerData.isCreditCustomer=="YES")
                    //   Container(
                    //     width: double.infinity,
                    //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    //     margin: const EdgeInsets.only(left: 16,right: 16,bottom: 16,top: 10),
                    //     decoration: BoxDecoration(
                    //       color: whiteFFFF,
                    //       borderRadius: BorderRadius.circular(16),
                    //       boxShadow: [
                    //         BoxShadow(
                    //           color: grey.withOpacity(0.1),
                    //           spreadRadius: 0.5,
                    //           blurRadius: 1,
                    //           offset: const Offset(0, 1),
                    //         ),
                    //       ],
                    //     ),
                    //     child: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         Text_Widget(
                    //           text: "Request Status",
                    //           fontSize: font16,
                    //           fontweight: wt500,
                    //         ),
                    //         sizedBoxHT5,
                    //         if(customerData.classification=="Watchman")
                    //           Consumer<SalesExecutiveProvider>(
                    //               builder: (context25,saleExPro,child) {
                    //                 return Row(
                    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                   crossAxisAlignment: CrossAxisAlignment.center,
                    //                   children: [
                    //                     Text_Widget(text: "FOC : ${saleExPro.numberOfFocBottles} Five Gallon Bottles", color: black1111, fontSize: font12),
                    //                     Container(
                    //                       alignment: Alignment.center,
                    //                       decoration:  BoxDecoration(
                    //                           color: saleExPro.focRequestStatus=="APPROVED"?greenFFE0:
                    //                           saleExPro.focRequestStatus=="PENDING"?blue9CFE:redEE2E0,
                    //                           borderRadius: const BorderRadius.all(Radius.circular(80))
                    //                       ),
                    //                       padding: const EdgeInsets.symmetric(horizontal: 9,vertical: 7),
                    //                       margin: const EdgeInsets.only(right: 5,bottom: 5),
                    //                       child:   Text_Widget(text: saleExPro.focRequestStatus,
                    //                           color: saleExPro.focRequestStatus=="APPROVED"?Colors.black87:
                    //                           saleExPro.focRequestStatus=="PENDING"?Colors.white:Colors.redAccent,
                    //                           fontSize: font13),
                    //                     )
                    //                   ],
                    //                 );
                    //               }
                    //           ),
                    //         if(customerData.isCreditCustomer=="YES")
                    //           Consumer<SalesExecutiveProvider>(
                    //               builder: (context25,saleExPro,child) {
                    //                 return Row(
                    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                   crossAxisAlignment: CrossAxisAlignment.center,
                    //                   children: [
                    //                     Text_Widget(text: "Credit Customer", color: black1111, fontSize: font14),
                    //                     Container(
                    //                       alignment: Alignment.center,
                    //                       decoration:  BoxDecoration(
                    //                           color: customerData.creditCustomerStatus=="APPROVED"?greenFFE0:
                    //                           customerData.creditCustomerStatus=="PENDING"?blue9CFE:redEE2E0,
                    //                           borderRadius: const BorderRadius.all(Radius.circular(80))
                    //                       ),
                    //                       padding: const EdgeInsets.symmetric(horizontal: 9,vertical: 7),
                    //                       margin: const EdgeInsets.only(right: 5,bottom: 5),
                    //                       child:   Text_Widget(text:customerData.creditCustomerStatus,
                    //                           color:customerData.creditCustomerStatus=="APPROVED"?Colors.black87:
                    //                           customerData.creditCustomerStatus=="PENDING"?Colors.white:redEE2E0,
                    //                           fontSize: font13),
                    //                     )
                    //                   ],
                    //                 );
                    //               }
                    //           ),
                    //
                    //       ],
                    //     ),
                    //   ),
                    Consumer<SalesExecutiveProvider>(
                        builder: (context25, saleExPro, child) {
                      print(
                          "approvedMarketingFocBottles: ${widget.customerData.approvedMarketingFocBottles}");
                      print(
                          "marketingFocBottlesCount: ${widget.customerData.marketingFocBottlesCount}");
                      print(
                          "marketingFocStatus: ${widget.customerData.marketingFocStatus}");
                      bool showFocSection = saleExPro.numberOfFocBottles > 0;
                      bool showCreditSection =
                          widget.customerData.isCreditCustomer == "YES";
                      bool showMarketingFoc =
                          (widget.customerData.marketingFocBottlesCount ?? 0) >
                                  0 ||
                              (widget.customerData
                                          .approvedMarketingFocBottles ??
                                      0) >
                                  0;

                      if (!showFocSection &&
                          !showCreditSection &&
                          !showMarketingFoc) {
                        return const SizedBox.shrink();
                      }

                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        margin: const EdgeInsets.only(
                            left: 16, right: 16, bottom: 16, top: 10),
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
                            Text_Widget(
                              text: "Request Status",
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                            sizedBoxHT5,

                            // if(customerData.classification=="Watchman" && saleExPro.numberOfFocBottles > 0)
                            if (saleExPro.numberOfFocBottles > 0)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: saleExPro.focRequestStatus ==
                                            "APPROVED"
                                        ? "FOC : ${saleExPro.approvedFocBottles} Five Gallon Bottless"
                                        : "FOC : ${saleExPro.numberOfFocBottles} Five Gallon Bottles",
                                    color: black1111,
                                    fontSize: font12,
                                  ),
                                  Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: saleExPro.focRequestStatus ==
                                                "APPROVED"
                                            ? greenFFE0
                                            : saleExPro.focRequestStatus ==
                                                    "PENDING"
                                                ? blue9CFE
                                                : redEE2E0,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80))),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 9, vertical: 7),
                                    margin: const EdgeInsets.only(
                                        right: 5, bottom: 5),
                                    child: Text_Widget(
                                        text: saleExPro.focRequestStatus,
                                        color: saleExPro.focRequestStatus ==
                                                "APPROVED"
                                            ? Colors.black87
                                            : saleExPro.focRequestStatus ==
                                                    "PENDING"
                                                ? Colors.white
                                                : Colors.redAccent,
                                        fontSize: font13),
                                  )
                                ],
                              ),
                            if ((widget.customerData.marketingFocBottlesCount ??
                                        0) >
                                    0 ||
                                (widget.customerData
                                            .approvedMarketingFocBottles ??
                                        0) >
                                    0)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: widget.customerData
                                                .marketingFocStatus ==
                                            "APPROVED"
                                        ? "M-FOC : ${(widget.customerData.approvedMarketingFocBottles ?? 0) > 0 ? widget.customerData.approvedMarketingFocBottles : widget.customerData.extraRequestedMFOCCount} Five Gallon Bottles"
                                        : "M-FOC : ${widget.customerData.marketingFocBottlesCount} Five Gallon Bottles",
                                    color: black1111,
                                    fontSize: font12,
                                  ),
                                  Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: (widget.customerData
                                                    .marketingFocStatus ==
                                                "APPROVED")
                                            ? greenFFE0
                                            : (widget.customerData
                                                        .marketingFocStatus ==
                                                    "PENDING")
                                                ? blue9CFE
                                                : redEE2E0,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80))),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 9, vertical: 7),
                                    margin: const EdgeInsets.only(
                                        right: 5, bottom: 5),
                                    child: Text_Widget(
                                        text: widget.customerData
                                                .marketingFocStatus ??
                                            "PENDING",
                                        color: (widget.customerData
                                                    .marketingFocStatus ==
                                                "APPROVED")
                                            ? Colors.black87
                                            : (widget.customerData
                                                        .marketingFocStatus ==
                                                    "PENDING")
                                                ? Colors.white
                                                : Colors.redAccent,
                                        fontSize: font13),
                                  )
                                ],
                              ),

                            if (widget.customerData.isCreditCustomer == "YES")
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Credit Customer",
                                      color: black1111,
                                      fontSize: font14),
                                  Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: widget.customerData
                                                    .creditCustomerStatus ==
                                                "APPROVED"
                                            ? greenFFE0
                                            : widget.customerData
                                                        .creditCustomerStatus ==
                                                    "PENDING"
                                                ? blue9CFE
                                                : redEE2E0,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80))),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 9, vertical: 7),
                                    margin: const EdgeInsets.only(
                                        right: 5, bottom: 5),
                                    child: Text_Widget(
                                        text: widget
                                            .customerData.creditCustomerStatus,
                                        color: widget.customerData
                                                    .creditCustomerStatus ==
                                                "APPROVED"
                                            ? Colors.black87
                                            : widget.customerData
                                                        .creditCustomerStatus ==
                                                    "PENDING"
                                                ? Colors.white
                                                : redEE2E0,
                                        fontSize: font13),
                                  )
                                ],
                              ),
                          ],
                        ),
                      );
                    }),
                    sizedBoxHT8,
                    Consumer<SalesExecutiveProvider>(
                      builder: (context1, provider, _) {
                        final pending = provider.pendingPetBottleDiscount;
                        final approved = provider.approvedPetBottleDiscount;
                        final rejected = provider.rejectedPetBottleDiscount;

                        if (pending == null &&
                            approved == null &&
                            rejected == null) {
                          return const SizedBox();
                        }

                        return Column(
                          children: [
                            if (pending != null)
                              _buildDiscountStatusCard(context, pending,
                                  Colors.orange, Icons.access_time_rounded),
                            if (approved != null)
                              _buildDiscountStatusCard(context, approved,
                                  Colors.green, Icons.check_circle_rounded),
                            if (rejected != null)
                              _buildDiscountStatusCard(context, rejected,
                                  Colors.red, Icons.cancel_rounded),
                          ],
                        );
                      },
                    ),
                    sizedBoxHT8,
                    Consumer<SalesExecutiveProvider>(
                      builder: (context1, provider, _) {
                        if (provider.petBottleFocRequestStatus.isEmpty) {
                          return const SizedBox();
                        }

                        Color statusColor = Colors.orange;
                        IconData statusIcon = Icons.access_time_rounded;
                        if (provider.petBottleFocRequestStatus == 'APPROVED') {
                          statusColor = Colors.green;
                          statusIcon = Icons.check_circle_rounded;
                        } else if (provider.petBottleFocRequestStatus ==
                            'REJECTED') {
                          statusColor = Colors.red;
                          statusIcon = Icons.cancel_rounded;
                        }

                        return _buildPetBottleFocStatusCard(
                            context, provider, statusColor, statusIcon);
                      },
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      margin: const EdgeInsets.only(
                          left: 16, right: 16, bottom: 16, top: 10),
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
                          Text_Widget(
                            text: "Follow-Up History",
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                          sizedBoxHT5,
                          Consumer<SalesExecutiveProvider>(
                              builder: (context23, provider, child) {
                            return widget
                                    .customerData.followUpHistoryList.isNotEmpty
                                ? ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: widget.customerData
                                        .followUpHistoryList.length,
                                    itemBuilder:
                                        (BuildContext context45, int index) {
                                      var item = widget.customerData
                                          .followUpHistoryList[index];
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text_Widget(
                                                    text: "Next Follow Up : ",
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                                Text_Widget(
                                                    text: provider
                                                        .outputDateFormat
                                                        .format(
                                                            item.followUpDate),
                                                    fontSize: font12),
                                              ],
                                            ),
                                            sizedBoxHT5,
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                    text: "Remark : ",
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                                SizedBox(
                                                    width: width * .65,
                                                    child: Text_Widget(
                                                        text: item.remark,
                                                        fontSize: font14)),
                                              ],
                                            ),
                                            sizedBoxHT5,
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                    text: provider
                                                        .outputDateTimeFormat
                                                        .format(item.addedDate),
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),
                                          ],
                                        ),
                                      );
                                    })
                                : const SizedBox.shrink();
                          }),
                        ],
                      ),
                    ),
                    sizedBoxHT8,
                    Consumer<SalesExecutiveProvider>(
                        builder: (context, value5, child) {
                      bool showPriceWarning =
                          widget.customerData.customerPrice <
                              value5.regionWaterPrice;
                      if (!showPriceWarning) {
                        return const SizedBox.shrink();
                      }
                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        margin: const EdgeInsets.only(
                            left: 16, right: 16, bottom: 16),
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // LEFT TITLE
                            Text_Widget(
                              text: "Price Approval",
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black,
                            ),

                            // RIGHT STATUS
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: (widget.customerData.priceChangeStatus ==
                                        "APPROVED")
                                    ? Colors.green.withOpacity(0.15)
                                    : (widget.customerData.priceChangeStatus ==
                                            "REJECTED")
                                        ? Colors.red.withOpacity(0.15)
                                        : Colors.orange.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text_Widget(
                                text: (widget.customerData.priceChangeStatus ==
                                            null ||
                                        widget.customerData.priceChangeStatus!
                                            .isEmpty)
                                    ? "PENDING"
                                    : widget.customerData.priceChangeStatus!
                                        .toUpperCase(),
                                fontSize: font12,
                                fontweight: wt600,
                                color: (widget.customerData.priceChangeStatus ==
                                        "APPROVED")
                                    ? Colors.green
                                    : (widget.customerData.priceChangeStatus ==
                                            "REJECTED")
                                        ? Colors.red
                                        : Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(
                      height: 8,
                    ),
                    // Visibility(
                    //   visible: widget.fromWhere != 'BRANCH_MANAGER',
                    //   child: Container(
                    //     padding: const EdgeInsets.only(
                    //       left: 16.0,
                    //     ),
                    //     margin: const EdgeInsets.symmetric(
                    //       horizontal: 15,
                    //     ),
                    //     height: height / 18.7,
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(14),
                    //       color: whiteFFFF,
                    //     ),
                    //     child: Row(
                    //       //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //       children: [
                    //         Row(
                    //           children: [
                    //             Image.asset(
                    //               'assets/notfolloup.png',
                    //               scale: 2,
                    //             ),
                    //             const SizedBox(width: 10),
                    //             Text_Widget(
                    //               text: 'Follow-Up Not Required',
                    //               fontSize: font12,
                    //             )
                    //           ],
                    //         ),
                    //         const Spacer(),
                    //         EnableSwitch_Widget1(
                    //           customerData: widget.customerData,
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Visibility(
          visible: widget.fromWhere != 'BRANCH_MANAGER',
          child: Consumer2<SalesExecutiveProvider, SalesManProvider>(
              builder: (context223, provider, salesManPro, child) {
            // print(
            //     "💰 CustomerPrice: ${widget.customerData.customerPrice} | RegionPrice: ${provider.regionWaterPrice} ");
            bool isPriceReduced =
                widget.customerData.customerPrice < provider.regionWaterPrice;
            bool isRejectedOrEmpty = (isPriceReduced &&
                    widget.customerData.priceChangeStatus != "APPROVED") ||
                widget.customerData.priceChangeStatus == "REJECTED";

            // return provider.isNotFollowUp?const SizedBox.shrink():

            return provider.isNotFollowUp
                ? const SizedBox.shrink()
                : (isRejectedOrEmpty
                    // && isRejectedOrEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text_Widget(
                          text: "Your price is not approved",
                          fontSize: font14,
                          fontweight: wt600,
                          color: Colors.red,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : widget.customerData.orderStatus == "CANCEL"
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Expanded(
                                  child: SecondaryButton_Widget(
                                      text: 'Cancel',
                                      textColor: whiteFFFF,
                                      backgroundColor: Colors.red,
                                      borderColor: Colors.red,
                                      width: double.infinity,
                                      onPressed: () {
                                        _showCancelConfirmationDialog(
                                            context, provider);
                                      }),
                                ),
                                sizedBoxWT10,
                                Expanded(
                                  child: PrimaryButton_Widget(
                                      text: ((widget.acknowledgmentStatus ??
                                                  provider
                                                      .taskAcknowledgmentStatus) ==
                                              'ACCEPTED')
                                          ? 'Save & Continue'
                                          : 'Continue',
                                      width: double.infinity,
                                      onPressed: () async {
                                        // if(!provider.isNotFollowUp){
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (context) => Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                scale: 5),
                                          ),
                                        );
                                        salesManPro.getCustomerCoupons(
                                            widget.region,
                                            customerId:
                                                widget.customerData.customerId);
                                        salesManPro.getFiveGallonProductId();
                                        provider.clearAddEnquiryControllers();
                                        provider.setCustomerWaterPrice(
                                            widget.customerData.customerPrice);
                                        provider.continueEnquiryOff();
                                        provider.updateIndex(
                                            widget.customerData.classification);
                                        provider.updateCustomerVatType(widget
                                                .customerData
                                                .customerTaxCategory ??
                                            'EXCLUDING');
                                        for (var element
                                            in salesManPro.couponsDataList) {
                                          element.isSelected = false;
                                        }
                                        // provider.fetchPetBottlesAndAccessories(widget.region);
                                        if (provider.petBottleList.isEmpty) {
                                          await provider
                                              .fetchPetBottlesAndAccessories(
                                                  widget.region);
                                        }
                                        await provider.fetchPetBottleFocStatus(
                                            widget.customerData.customerId);
                                        await provider
                                            .fetchPetBottleDiscountByCustomerId(
                                                widget.customerData.customerId);

                                        print(
                                            "🔴 products length: ${widget.customerData.products.length}");
                                        if (widget
                                            .customerData.products.isNotEmpty) {
                                          await provider
                                              .preloadProductsSelectionsWithOriginalPrice(
                                                  widget.customerData.products);
                                        }
                                        provider.isPetBottleCustomer = widget
                                                .customerData
                                                .isPetBottleCustomer
                                                .toString()
                                                .toUpperCase() ==
                                            'YES';
                                        // callNext(SalesDetailsScreen_AddEnquirySE(docId: customerData.enquiryId,userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId,route:customerData.route, fromWhere: 'NEW',loginUserType: 'Sales Executive', customerId: customerData.customerId, fromAddedEnquiry: '',), context);
                                        ///ASIF COMMENTED FOR WEB
                                        if (context.mounted) {
                                          Navigator.pop(context);
                                          print("afsfasdasdasdasd");
                                          callNext(
                                              CustomerSalesDetailsScreen(
                                                docId: widget
                                                    .customerData.enquiryId,
                                                userId: widget.userId,
                                                userName: widget.userName,
                                                userPhone: widget.userPhone,
                                                region: widget.region,
                                                regionId: widget.regionId,
                                                route:
                                                    widget.customerData.route,
                                                fromWhere: 'NEW',
                                                loginUserType:
                                                    'Sales Executive',
                                                customerId: widget
                                                    .customerData.customerId,
                                                fromAddedEnquiry: '',
                                                customerCategory: widget
                                                    .customerData
                                                    .classification,
                                                customerData:
                                                    widget.customerData,
                                                taskId: widget.taskId,
                                              ),
                                              context);
                                        }
                                        // if (context.mounted)
                                        //   Navigator.pop(context);
                                        // callNext(
                                        //     CustomerSalesDetailsScreen(
                                        //       docId:
                                        //           widget.customerData.enquiryId,
                                        //       userId: widget.userId,
                                        //       userName: widget.userName,
                                        //       userPhone: widget.userPhone,
                                        //       region: widget.region,
                                        //       regionId: widget.regionId,
                                        //       route: widget.customerData.route,
                                        //       fromWhere: 'NEW',
                                        //       loginUserType: 'Sales Executive',
                                        //       customerId: widget
                                        //           .customerData.customerId,
                                        //       fromAddedEnquiry: '',
                                        //       customerCategory: widget
                                        //           .customerData.classification,
                                        //       customerData: widget.customerData,
                                        //       taskId: widget.taskId,
                                        //     ),
                                        //     context);

                                        // }
                                      }),
                                ),
                              ],
                            ),
                          ));
          }),
        ),
      ),
    );
  }
}

Widget _buildDiscountStatusCard(
  BuildContext context,
  PetBottleDiscountModel discount,
  Color statusColor,
  IconData statusIcon,
) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 10),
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
        Row(
          children: [
            Icon(statusIcon, color: statusColor, size: 18),
            const SizedBox(width: 6),
            Text_Widget(
              text:
                  "Pet Bottle Request - ${discount.approvalStatus == 'PENDING' ? 'Pending' : discount.approvalStatus == 'APPROVED' ? 'Approved' : 'Rejected'}",
              fontSize: font16,
              fontweight: wt500,
              color: statusColor,
            ),
          ],
        ),
        sizedBoxHT8,
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: discount.products.length,
          separatorBuilder: (_, __) =>
              Divider(color: grey.withOpacity(0.15), height: 10),
          itemBuilder: (context, index) {
            final product = discount.products[index];
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text_Widget(
                    text: product.productName,
                    fontSize: font13,
                    fontweight: wt400,
                  ),
                ),
                Text_Widget(
                  text: "x${product.count}",
                  fontSize: font13,
                  fontweight: wt400,
                  color: grey,
                ),
                const SizedBox(width: 12),
                Text_Widget(
                  text: "AED ${product.productPrice.toStringAsFixed(2)}",
                  fontSize: font13,
                  fontweight: wt500,
                ),
                if (discount.approvalStatus == "PENDING" ||
                    discount.approvalStatus == "APPROVED")
                  Row(
                    children: [
                      const SizedBox(width: 12),
                      InkWell(
                          onTap: () {
                            deleteProductDialogue(
                                context,
                                product,
                                discount,
                                Provider.of<SalesExecutiveProvider>(context,
                                    listen: false));
                          },
                          child: const Icon(
                            Icons.cancel_outlined,
                            color: grey,
                            size: 25,
                          ))
                    ],
                  )
              ],
            );
          },
        ),
        sizedBoxHT8,
        Divider(color: grey.withOpacity(0.2), height: 1),
        sizedBoxHT8,
        if (discount.approvalStatus == "PENDING")
          GestureDetector(
            onTap: discount.approvalStatus == "PENDING"
                ? () => _showPendingEditDialog(
                      context,
                      discount,
                      Provider.of<SalesExecutiveProvider>(context,
                          listen: false),
                    )
                : null,
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: discount.approvalStatus == "APPROVED"
                    ? greenFFE0
                    : discount.approvalStatus == "PENDING"
                        ? blue9CFE
                        : redEE2E0,
                borderRadius: const BorderRadius.all(Radius.circular(80)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
              margin: const EdgeInsets.only(right: 5, bottom: 5),
              child: Text_Widget(
                text: discount.approvalStatus,
                color: discount.approvalStatus == "APPROVED"
                    ? Colors.black87
                    : discount.approvalStatus == "PENDING"
                        ? Colors.white
                        : Colors.redAccent,
                fontSize: font13,
              ),
            ),
          ),
      ],
    ),
  );
}

// Widget _buildPetBottleFocStatusCard(
//   BuildContext context,
//   SalesExecutiveProvider provider,
//   Color statusColor,
//   IconData statusIcon,
// ) {
//   final productsMap = provider.petBottleFocProducts ?? {};
//   final List<dynamic> productsList = productsMap.values.toList();
//
//   return Container(
//     width: double.infinity,
//     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//     margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 10),
//     decoration: BoxDecoration(
//       color: whiteFFFF,
//       borderRadius: BorderRadius.circular(16),
//       boxShadow: [
//         BoxShadow(
//           color: grey.withOpacity(0.1),
//           spreadRadius: 0.5,
//           blurRadius: 1,
//           offset: const Offset(0, 1),
//         ),
//       ],
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Icon(statusIcon, color: statusColor, size: 18),
//             const SizedBox(width: 6),
//             Text_Widget(
//               text:
//                   "Pet Bottle FOC - ${provider.petBottleFocRequestStatus == 'PENDING' ? 'Pending' : provider.petBottleFocRequestStatus == 'APPROVED' ? 'Approved' : 'Rejected'}",
//               fontSize: font16,
//               fontweight: wt500,
//               color: statusColor,
//             ),
//           ],
//         ),
//         sizedBoxHT8,
//         ListView.separated(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: productsList.length,
//           separatorBuilder: (_, __) =>
//               Divider(color: grey.withOpacity(0.15), height: 10),
//           itemBuilder: (context, index) {
//             final product = productsList[index] as Map<String, dynamic>;
//             return Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Text_Widget(
//                     text: product['NAME'] ?? 'Unknown',
//                     fontSize: font13,
//                     fontweight: wt400,
//                   ),
//                 ),
//                 Text_Widget(
//                   text: "Qty: ${product['FOC_QUANTITY'] ?? 0}",
//                   fontSize: font13,
//                   fontweight: wt500,
//                   color: blue3F9D,
//                 ),
//               ],
//             );
//           },
//         ),
//         sizedBoxHT8,
//         Divider(color: grey.withOpacity(0.2), height: 1),
//         sizedBoxHT8,
//         Container(
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             color: provider.petBottleFocRequestStatus == "APPROVED"
//                 ? greenFFE0
//                 : provider.petBottleFocRequestStatus == "PENDING"
//                 ? blue9CFE
//                 : redEE2E0,
//             borderRadius: const BorderRadius.all(Radius.circular(80)),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
//           margin: const EdgeInsets.only(right: 5, bottom: 5),
//           child: Text_Widget(
//             text: provider.petBottleFocRequestStatus,
//             color: provider.petBottleFocRequestStatus == "APPROVED"
//                 ? Colors.black87
//                 : provider.petBottleFocRequestStatus == "PENDING"
//                 ? Colors.white
//                 : Colors.redAccent,
//             fontSize: font13,
//           ),
//         ),
//       ],
//     ),
//   );
// }

Widget _buildPetBottleFocStatusCard(
  BuildContext context,
  SalesExecutiveProvider provider,
  Color statusColor,
  IconData statusIcon,
) {
  final productsMap = provider.petBottleFocProducts ?? {};
  final List<dynamic> productsList = productsMap.values.toList();

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 10),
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
        Row(
          children: [
            Icon(statusIcon, color: statusColor, size: 18),
            const SizedBox(width: 6),
            Text_Widget(
              text:
                  "Pet Bottle FOC - ${provider.petBottleFocRequestStatus == 'PENDING' ? 'Pending' : provider.petBottleFocRequestStatus == 'APPROVED' ? 'Approved' : 'Rejected'}",
              fontSize: font16,
              fontweight: wt500,
              color: statusColor,
            ),
          ],
        ),
        sizedBoxHT8,
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: productsList.length,
          separatorBuilder: (_, __) =>
              Divider(color: grey.withOpacity(0.15), height: 10),
          itemBuilder: (context, index) {
            final product = productsList[index] as Map<String, dynamic>;
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text_Widget(
                    text: product['NAME'] ?? 'Unknown',
                    fontSize: font13,
                    fontweight: wt400,
                  ),
                ),
                Text_Widget(
                  text: "Qty: ${product['FOC_QUANTITY'] ?? 0}",
                  fontSize: font13,
                  fontweight: wt500,
                  color: blue3F9D,
                ),
              ],
            );
          },
        ),
        sizedBoxHT8,
        Divider(color: grey.withOpacity(0.2), height: 1),
        sizedBoxHT8,
        Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: provider.petBottleFocRequestStatus == "APPROVED"
                ? greenFFE0
                : provider.petBottleFocRequestStatus == "PENDING"
                    ? blue9CFE
                    : redEE2E0,
            borderRadius: const BorderRadius.all(Radius.circular(80)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
          margin: const EdgeInsets.only(right: 5, bottom: 5),
          child: Text_Widget(
            text: provider.petBottleFocRequestStatus,
            color: provider.petBottleFocRequestStatus == "APPROVED"
                ? Colors.black87
                : provider.petBottleFocRequestStatus == "PENDING"
                    ? Colors.white
                    : Colors.redAccent,
            fontSize: font13,
          ),
        ),
      ],
    ),
  );
}

void _showPendingEditDialog(
  BuildContext context,
  PetBottleDiscountModel discount,
  SalesExecutiveProvider provider,
) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return AlertDialog(
        backgroundColor: clFFFFFF,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Text_Widget(
              text: "Edit Pending Products",
              fontSize: font16,
              fontweight: wt600,
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text_Widget(
                      text: "Product",
                      fontSize: font13,
                      fontweight: wt600,
                      color: grey,
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text_Widget(
                      text: "Qty",
                      fontSize: font13,
                      fontweight: wt600,
                      color: grey,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text_Widget(
                      text: "Price (AED)",
                      fontSize: font13,
                      fontweight: wt600,
                      color: grey,
                    ),
                  ),
                ],
              ),
              Divider(color: grey.withOpacity(0.2)),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: discount.products.length,
                separatorBuilder: (_, __) =>
                    Divider(color: grey.withOpacity(0.1), height: 10),
                itemBuilder: (context, index) {
                  final product = discount.products[index];
                  return Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text_Widget(
                          text: product.productName,
                          fontSize: font13,
                          fontweight: wt400,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text_Widget(
                          text: "x${product.count}",
                          fontSize: font13,
                          fontweight: wt400,
                          color: grey,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: product.priceController,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          style: TextStyle(fontSize: font13),
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide:
                                  BorderSide(color: grey.withOpacity(0.3)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: blue3F9D),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text_Widget(text: "Cancel", fontSize: font13, color: grey),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: blue3F9D,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () async {
              bool isValid = discount.products.every(
                (p) => double.tryParse(p.priceController.text.trim()) != null,
              );

              if (!isValid) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please enter valid prices")),
                );
                return;
              }

              Navigator.pop(ctx);

              await provider.updatePendingProductPrices(
                docId: discount.docId,
                custId: discount.customerId,
                products: discount.products,
              );
            },
            child: provider.updatePetBottleLoader
                ? const Center(
                    child: CircularProgressIndicator(
                    color: clFFFFFF,
                  ))
                : Text_Widget(text: "Save", fontSize: font13, color: whiteFFFF),
          ),
        ],
      );
    },
  );
}

void deleteProductDialogue(
  BuildContext context,
  DiscountedProductModel product,
  PetBottleDiscountModel discount,
  SalesExecutiveProvider provider,
) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Text_Widget(
              text: "Delete Product",
              fontSize: font16,
              fontweight: wt600,
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text:
                  "Are you sure you want to remove this product from the request?",
              fontSize: font13,
              color: black5454,
            ),
            sizedBoxHT8,
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: redEE2E0.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: product.productName,
                    fontSize: font13,
                    fontweight: wt600,
                  ),
                  const SizedBox(height: 4),
                  Text_Widget(
                    text:
                        "Qty: x${product.count}  |  AED ${product.productPrice.toStringAsFixed(2)}",
                    fontSize: font12,
                    color: black5454,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                Text_Widget(text: "Cancel", fontSize: font13, color: black5454),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: red40000,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              product.approvalStatus == 'PENDING'
                  ? await provider.deletePendingProduct(
                      docId: discount.docId,
                      customerId: discount.customerId,
                      productId: product.productId,
                      productName: product.productName,
                    )
                  : await provider.deleteApprovedProduct(
                      docId: discount.docId,
                      customerId: discount.customerId,
                      productId: product.productId,
                      productName: product.productName,
                    );
            },
            child: provider.deletePetBottleLoader
                ? const Center(
                    child: CircularProgressIndicator(
                    color: clFFFFFF,
                  ))
                : Text_Widget(
                    text: "Delete", fontSize: font13, color: whiteFFFF),
          ),
        ],
      );
    },
  );
}

class EnableSwitch_Widget1 extends StatefulWidget {
  final CustomerDetailsModel customerData;
  const EnableSwitch_Widget1({super.key, required this.customerData});

  @override
  _EnableSwitch_Widget1State createState() => _EnableSwitch_Widget1State();
}

class _EnableSwitch_Widget1State extends State<EnableSwitch_Widget1> {
  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
        builder: (context23, provider, child) {
      return Transform.scale(
        scale: 0.68,
        child: Switch(
          value: provider.isNotFollowUp,
          onChanged: (val) async {
            if (val) {
              final confirmed = await showDialog<bool>(
                context: context,
                barrierDismissible: false,
                builder: (_) => AlertDialog(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  content: Text(
                    'Are you sure you want to mark this enquiry as "Follow-Up Not Required"?\n\nThis means no further follow-up will be taken.',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            fontSize: font14,
                            fontWeight: wt400,
                            color: Colors.black)),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(_, false),
                      child: Text('Cancel',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: font16,
                                  fontWeight: wt500,
                                  color: Colors.blue))),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(_, true),
                      child: Text('Yes',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: font16,
                                  fontWeight: wt500,
                                  color: Colors.red))),
                    ),
                  ],
                ),
              );
              if (confirmed != true) return;
            }
            provider.setDndStatus(val);
            provider.setFollowupNotRequired(val);
            provider.updateNotRequiredFollowup(widget.customerData);
            finish(context);
          },
          activeColor: whiteFFFF, // Color when the switch is on
          inactiveThumbColor: whiteFFFF, // Color of the thumb when off
          inactiveTrackColor: grey9F9F, // Color of the track when off
          trackColor: WidgetStateProperty.resolveWith<Color?>(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.selected)) {
                return red30000; // Color of the track when on
              }
              return grey9F9F; // Color of the track when off
            },
          ),
        ),
      );
    });
  }
}
