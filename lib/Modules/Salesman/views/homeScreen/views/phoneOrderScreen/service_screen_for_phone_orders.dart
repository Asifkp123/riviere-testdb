import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/pick_up_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/replace_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/standby_for_product.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/standby_screen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Service Technician/views/homeScreen/scanQr_Screen.dart';
import '../../../../controllers/salesManProvider.dart';
import '../../../../models/serviceRequestSalesman.dart';
import '../sales_details_screen.dart';

class ServiceScreenForPhoneOrders extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String region;
  final String regionId;
  final ServiceRequestSalesMan request;

  const ServiceScreenForPhoneOrders({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.region,
    required this.regionId,
    required this.request,
  });

  @override
  State<ServiceScreenForPhoneOrders> createState() => _ServiceScreenForPhoneOrdersState();
}

class _ServiceScreenForPhoneOrdersState extends State<ServiceScreenForPhoneOrders> {
  @override
  void initState() {
    super.initState();
    // Use a small delay or postFrameCallback if context is needed, 
    // but try to clear it to ensure "Select Date" shows up if model is empty.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<SalesManProvider>(context, listen: false).dateController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Service",
        fontSize: 16,
      ),
      body: IssueCard(
        addedByName: widget.addedByName,
        addedByPhone: widget.addedByPhone,
        addedById: widget.addedById,
        request: widget.request,
        region: widget.region,
        regionId: widget.regionId,
      ),
    );
  }
}



class IssueCard extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String region;
  final String regionId;
  final ServiceRequestSalesMan request;

  IssueCard({
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.region,
    required this.regionId,
    required this.request,
  });

  String formatDate(Timestamp timestamp) {
    final date = timestamp.toDate();
    return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
  }
  List<String> gridname = ["Serviced", "Pick up", "Stand by"];
  List<String> grindsecond = [
    "Serviced",
    "Pick up",
    "Stand by",
  ];

  @override
  Widget build(BuildContext context) {
    // List<Widget> screens = [
    //   SalesDetailsScreen(),
    //   SalesDetailsScreen(),
    //   SalesDetailsScreen(),
    //   SalesDetailsScreen()
    // ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                  text: request.buildingname,
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(19),
                              image: DecorationImage(
                                image: (() {
                                  // This will tell us if the model itself is null or just the image field
                                  print("DEBUG: Request ID: ${request.serviceRequestId} | Image: ${request.serviceProductImage}");

                                  if (request.serviceProductImage != null && request.serviceProductImage!.isNotEmpty) {
                                    return NetworkImage(request.serviceProductImage!);
                                  }

                                  // Secondary fallback: check the servicePhoto field which you also have in your model
                                  if (request.servicePhoto.isNotEmpty) {
                                    return NetworkImage(request.servicePhoto);
                                  }

                                  return const AssetImage('assets/images/cooler.jpg');
                                }()) as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: request.complaintTitle,
                                  color: blue8ED0,
                                  fontweight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                                Text_Widget(
                                  text: request.complaintDetails,
                                  color: Colors.black,
                                  fontweight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                                // const SizedBox(height: 4),
                                // Text_Widget(
                                //   text:
                                //       "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.",
                                //   fontSize: 12,
                                //   fontweight: wt400,
                                // ),
                                SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      formatDate(request.createdDate),
                                      style: TextStyle(color: Colors.grey, fontSize: 12),
                                    ),
                                    Text_Widget(
                                      text: request.requestStatus == "Returned" ? "4 AED" : "",
                                      fontSize: 15,
                                      fontweight: wt600,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: const Color.fromARGB(125, 244, 244, 245),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: request.customerName,
                                color: black0000,
                                fontweight: wt400,
                                fontSize: font10),
                            sizedBoxHT3,
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text:request.customerPhone,
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5A5A,
                                    ),
                                    Text_Widget(
                                      text: request.customerId,
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5A5A,
                                    ),
                                  ],
                                ),
                                Expanded(
                                  child: Consumer<SalesmenHomescreenProvider>(
                                      builder: (context1, value1, child) {
                                    return  Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                        InkWell(
                                        onTap: () {
                                        value1.launchGoogleMaps();
                                        print('map Button clicked');
                                        },
                                        child: Image.asset(
                                        'assets/mapButton.png',
                                        scale: 2.9,
                                        ),
                                        ),
                                        sizedBoxWT10,
                                        InkWell(
                                        onTap: () {
                                        whatsappLaunch(number: request.customerPhone, message: '');
                                        print('whatsapp Button clicked');
                                        },
                                        child: Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.9,
                                        ),
                                        ),
                                        sizedBoxWT10,
                                        InkWell(
                                        onTap: () {
                                        launchUrl(Uri.parse("tel://${request.customerPhone}"));
                                        print('call Button clicked');
                                        },
                                        child: Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.67,
                                        ),
                                        ),
                                        ],
                                        );
                                  }),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT8,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding:
                                const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(42),
                              color: greyF4F5,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.corporate_fare_outlined,
                                  color: black0000,
                                  size: 14,
                                ),
                                const SizedBox(
                                  width: 2,
                                ),
                                Text_Widget(
                                  text: request.floorno,
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT8,
                          Container(
                            padding:
                                const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(42),
                              color: greyF4F5,
                            ),
                            child: Row(
                              children: [
                                const ImageIcon(
                                  AssetImage('assets/icons/stackIcon.png'),
                                  color: black0000,
                                  size: 14,
                                ),
                                const SizedBox(
                                  width: 2,
                                ),
                                Text_Widget(
                                  text: request.routeno,
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT8,
                          Container(
                            padding:
                                const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(42),
                              color: greyF4F5,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.bed_outlined,
                                  color: black0000,
                                  size: 16,
                                ),
                                const SizedBox(
                                  width: 2,
                                ),
                                Text_Widget(
                                  text: request.buildingno,
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      const Text_Widget(
                        text: "Finish Service By",
                        fontSize: 12.73,
                        color: Colors.black,
                        fontweight: FontWeight.w500,
                      ),
                      sizedBoxHT8,
                      Consumer3<SalesManProvider,SalesmenHomescreenProvider, Servicerequestcontrollers>(
                          builder: (context23,salesManPro,homeProvider,serviceReqPro,child) {
                            return InkWell(
                              onTap: ()  {
                                salesManPro.selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime(2100),
                                  firstDate: DateTime.now(),
                                  initialDate: request.finishServiceBy != null ? request.finishServiceBy!.toDate() : DateTime.now(),
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    DateTime firstDate = DateTime(
                                        selectedDate.year, selectedDate.month, selectedDate.day);

                                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                                    salesManPro.dateController.text = DateFormat('E, dd MMM').format(selectedDate);

                                    print("selected  ${request.serviceRequestId}");
                                    await serviceReqPro.updateFinishServiceByDate(request.serviceRequestId, selectedDate);

                                    salesManPro.notifyListeners();
                                  },
                                );
                              },

                              child: Container(
                                width:250 ,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: greyF4F5,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text_Widget(
                                      text: (salesManPro.dateController.text.isNotEmpty && salesManPro.dateController.text != DateFormat('E,dd MMM').format(DateTime.now()))
                                          ? salesManPro.dateController.text 
                                          : (request.finishServiceBy != null 
                                              ? DateFormat('E, dd MMM').format(request.finishServiceBy!.toDate()) 
                                              : "Select Date"),
                                      fontSize: 14,
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.calendar_month, color: grey5454,),
                                  ],
                                ),
                              ),
                            );
                          }
                      ),
                      sizedBoxHT8,
                      const Text_Widget(
                        text: "Riviere Product",
                        fontSize: 12.73,
                        color: Colors.black,
                        fontweight: FontWeight.w500,
                      ),
                      sizedBoxHT12,
                      Consumer<SalesManProvider>(
                        builder: (context5,salesManPro,child) {
                          return GridView.builder(
                            shrinkWrap: true,
                            itemCount: gridname.length,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 8.0,
                              mainAxisSpacing: 15,
                              childAspectRatio: 4,
                            ),
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  salesManPro.pickUpProductSerialCt.clear();
                                  if(index==0){
                                    showServicedDialog(context,addedById,addedByName,addedByPhone,request.serviceRequestId);
                                  }else if(index == 1){
                                    callNextReplacement( PickUpScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,region: region,regionId: regionId,
                                      requestId: request.serviceRequestId,request: request,), context);
                                  }else if( index == 2){
                                    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
                                    salesmanPro.clearExtraAgreementControllers();
                                    callNextReplacement( PickUpScreenStandBy(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,region: region,regionId: regionId,
                                      requestId: request.serviceRequestId,request: request,), context);
                                  }else if(index == 3){
                                    callNextReplacement(
                                        ReplaceScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,requestId:request.serviceRequestId,), context);
                                  }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: whiteF4F4,
                                    border: Border.all(color: blue3F9D),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Center(
                                    child: Text_Widget(
                                      color: blue3F9D,
                                      text: gridname[index],
                                      fontSize: 14,
                                      fontweight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }
                      ),
                      sizedBoxHT17,
                      Text_Widget(
                        text: "Outside Brand Product",
                        fontSize: 12.73,
                        color: Colors.black,
                        fontweight: FontWeight.w500,
                      ),
                      sizedBoxHT12,
                      GridView.builder(
                        shrinkWrap: true,
                        itemCount: grindsecond.length,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 8.0,
                          mainAxisSpacing: 15,
                          childAspectRatio: 4,
                        ),
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              index == 0 ? showServicedDialog(context,addedById,addedByName,addedByPhone,request.serviceRequestId) : null;
                              index == 1
                                  ? showPickUpDialog(context)
                                  : index == 2
                                      ? showPickUpDialogForStadBuy(context)
                                      : null;
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: whiteF4F4,
                                border: Border.all(
                                  color: blue3F9D,
                                ),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Center(
                                child: Text_Widget(
                                  color: blue3F9D,
                                  text: grindsecond[index],
                                  // text: 'jjjjjjjjj',
                                  fontSize: 14,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showServicedDialog(BuildContext context,String addedById,String addedByName,String addedByPhone,String reqId) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final formKey = GlobalKey<FormState>();
    final remarksController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Center(
              child: Text_Widget(
            text: 'Serviced',
            fontSize: font14,
            fontweight: wt600,
          )),
          content: Form(
            key: formKey,
            child: Container(
              width: double.infinity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField_Widget(
                    hintText: 'Remarks',
                    title: "Remarks",
                    controller: remarksController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Remarks';
                      }
                      return null;
                    },
                  ),
                  sizedBoxHT20,
                  Row(
                    children: [
                      Expanded(
                        child: SecondaryButton_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          onPressed: () {
                            Navigator.pop(dialogContext);
                          },
                          width: width / 3,
                        ),
                      ),
                      sizedBoxWT5,
                      Consumer<Servicerequestcontrollers>(
                          builder: (context1, value1, child) {
                          return Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Serviced',
                              fontSize: font14,
                              onPressed: () async {
                                await value1.updateServiceRequestStatus(
                                  dialogContext,
                                  reqId,
                                  "SERVICED",
                                  remarksController.text,
                                );
                                if (!dialogContext.mounted) return;
                                Navigator.pop(dialogContext);
                                if (!context.mounted) return;
                                Navigator.pop(context);
                              },
                              width: width / 3,
                            ),
                          );
                        }
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showPickUpDialog(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Center(
              child: Text_Widget(
            text: 'Ensure Product has been collected',
            fontSize: font14,
            fontweight: wt600,
          )),
          content: Container(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField_Widget(
                  hintText: 'Brand Name',
                  title: "Brand Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Brand Name';
                    }
                    return null;
                  },
                ),
                sizedBoxHT10,
                TextFormField_Widget(
                  hintText: 'Serial Number',
                  title: "Serial Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Serial Number';
                    }
                    return null;
                  },
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        width: width / 3,
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Confirm',
                        fontSize: font14,
                        onPressed: () {
                          // callNextReplacement(const PhoneOrderScreen(), context);
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                       PhoneOrderScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRouteNumber: '', fromWhere: '', userDesignation: '',)));
                        },
                        width: width / 3,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void showPickUpDialogForStadBuy(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Center(
              child: Text_Widget(
            text: 'Ensure Product has been collected',
            fontSize: font14,
            fontweight: wt600,
          )),
          content: Container(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField_Widget(
                  hintText: 'Brand Name',
                  title: "Brand Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Brand Name';
                    }
                    return null;
                  },
                ),
                sizedBoxHT10,
                TextFormField_Widget(
                  hintText: 'Serial Number',
                  title: "Serial Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Serial Number';
                    }
                    return null;
                  },
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        width: width / 3,
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Continue',
                        fontSize: font14,
                        onPressed: () {
                          callNext( StandbyScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,requestId: request.serviceRequestId,), context);
                        },
                        width: width / 3,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
