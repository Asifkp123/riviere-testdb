import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/profileScreenforSalesTechnician.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/scanQr_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTech_TabBody_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_TabBar_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import 'NotificationScreen.dart';
import 'barcodeScanning.dart';



class ServiceTechnicianHomeScreen extends StatefulWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;

  String? selectedServiceCategory;

   ServiceTechnicianHomeScreen({super.key,this.selectedServiceCategory,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto});

  @override
  State<ServiceTechnicianHomeScreen> createState() => _ServiceTechnicianHomeScreenState();
}

class _ServiceTechnicianHomeScreenState extends State<ServiceTechnicianHomeScreen> {
  final GlobalKey<SearchBarWidgetState> _searchBarKey = GlobalKey();
  ServiceRequestSalesMan? serviceRequest;
  @override
  void initState() {
    super.initState();

    final categoryProvider = Provider.of<MainProvider>(context, listen: false);
    final serviceRequestPro = Provider.of<Servicerequestcontrollers>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.selectedServiceCategory != null &&
          widget.selectedServiceCategory!.isNotEmpty) {
        categoryProvider.setServiceTechCategory(widget.selectedServiceCategory!);
      }

      // serviceRequestPro.fetchServiceRequestCount(widget.userRouteNumber, widget.userRegion);
      // serviceRequestPro.fetchAndSetNotifications(widget.userRouteNumber, widget.userRegion);
      // serviceRequestPro.fetchAllSalesServiceRequests(widget.userRegionId);
      //
      // serviceRequestPro.fetchAllFacilityServiceRequests(widget.userRegionId);

      // serviceRequestPro.fetchPickUpServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchPickUpFacilityServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchServicePendingRequests(widget.userRegionId);
      // serviceRequestPro.fetchServiceFacilityServiceRequests(widget.userRegionId);
      // serviceRequestPro.fetchInProgressServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchInProgressFacilityServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchPostponedServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchPostponedFacilityServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchServicedFacilityServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchReturnedFacilityServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchApprovedFacilityServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchCustomerApprovalServiceRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchServicedRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchReturnRequests(widget.userRouteNumber);
      // serviceRequestPro.fetchApprovedServiceRequests(widget.userRouteNumber);
    });

  }
  @override
  Widget build(BuildContext context) {
    print(widget.userRouteNumber);
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);
    final serviceRequestPro = Provider.of<Servicerequestcontrollers>(context, listen: false);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        return showExitPopup(context);
      },
      child: Scaffold(
        backgroundColor: whiteF4F4,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          scrolledUnderElevation: 0,
          backgroundColor: whiteFFFF,
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                onTap: (){
                  callNext(ProfileScreenForServiceTechnician(userId: widget.userId,userName: widget.userName,userPhone: widget.userPhone,), context);
                },
                child:  CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage('assets/images/personimg.png'),
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: width / 2.15,
                    child:  Text_Widget(
                      text: widget.userName,
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: blue2C3F,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                  ),
                   Row(
                    children: [
                      Text_Widget(
                          text:widget.userPhone ,
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: grey5454),
                    ],
                  ),
                ],
              ),
            ],
          ),
          actions: [

              Consumer<Servicerequestcontrollers>(
                builder: (context, serReq, __) => IconButton(
                  onPressed: () {
                    callNext(
                      NotificationscreenServiceTech(serviceTechid: widget.userId,userRouteNumber: widget.userRouteNumber,userRegion: widget.userRegion,),
                      context,
                    );
                  },
                  icon: Badge.count(
                    backgroundColor: Colors.red,
                    count: serReq.unviewedCount,
                    child: const Icon(
                      Icons.notifications_none_rounded,
                      size: 24,
                      color: blue2C3F,
                    ),
                  ),
                ),
              ),
              sizedBoxWT15,
            ],




        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer2<MainProvider,Servicerequestcontrollers>(builder: (context, mainPro,serreq, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                        image: AssetImage(
                          "assets/images/blueBgBox.png",
                        ),
                        fit: BoxFit.fill),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Service Performance Overview",
                        style: GoogleFonts.balooBhaijaan2(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: whiteFFFF),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: width / 3.45,
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                image: const DecorationImage(
                                    image: AssetImage(
                                        "assets/images/whiteBgBox.png"),
                                    fit: BoxFit.fill)),
                            child:  Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GradientText(
                                  text:serviceRequestPro.combinedTotalCount.toString() ,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF0596FD),
                                      Color(0xFF007FE6),
                                      Color(0xFF0075E1),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                Text_Widget(
                                  text: "Total",
                                  fontSize: 12,
                                  fontweight: FontWeight.w500,
                                  color: blue017A,
                                ),
                                SizedBox(
                                  height: 2,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: width / 3.45,
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                image: const DecorationImage(
                                    image: AssetImage(
                                        "assets/images/whiteBgBox.png"),
                                    fit: BoxFit.fill)),
                            child:  Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GradientText(
                                  text: serviceRequestPro.combinedcompletedCount.toString(),
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF00CF75),
                                      Color(0xFF00BC5E),
                                      Color(0xFF009E2D),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                Text_Widget(
                                  text: "Completed",
                                  fontSize: 12,
                                  fontweight: FontWeight.w500,
                                  color: green01AD,
                                ),
                                SizedBox(
                                  height: 2,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: width / 3.45,
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                image: const DecorationImage(
                                    image: AssetImage(
                                        "assets/images/whiteBgBox.png"),
                                    fit: BoxFit.fill
                                )),
                            child:  Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GradientText(
                                  text: serviceRequestPro.pendingTotalCount.toString(),
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFFF8BA00),
                                      Color(0xFFF6A900),
                                      Color(0xFFF29200),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                Text_Widget(
                                  text: "Pending",
                                  fontSize: 12,
                                  fontweight: FontWeight.w500,
                                  color: yellowF49D,
                                ),
                                SizedBox(
                                  height: 2,
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SearchBar_Widget(
                      key: _searchBarKey,
                      label: "Search Serial Number , Product ",
                      length: width / 1.5,
                      iconColor: black1616,

                    ),
                    InkWell(
                      onTap: () {
                        serreq.toggleDateRowVisibilityHomeScreen();
                      },
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(vertical: 10.5, horizontal: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                            child: Icon(
                          Icons.calendar_month_outlined,
                          color: blue2C3F,
                          size: 24,
                        )),
                      ),
                    ),
                    InkWell(
                      onTap: () {


                          callNext(
                            Barcodescanning(
                              userRegion: widget.userRegion,
                              userDesignation: widget.userDesignation,
                              userRegionId: widget.userRegionId,
                              userRouteNumber: widget.userRouteNumber,
                              userPhoto: widget.userPhoto,
                              userName: widget.userName,
                              userId: widget.userId,
                              userPhone: widget.userPhone,
                            ),
                            context,
                          );

                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 11),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                            child: Image.asset(
                          "assets/images/scannerIcon.png",
                          scale: 4.7,
                        )),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16,),
                if (serreq.showDateRowHomeScreen)
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () => serreq.salesManagerHomeScreenSelectFromDate(context),
                            child: Container(
                              width: width / 2.15,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 16),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    color: blue2C3F,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  serreq.salesManagerHomeScreenSelectedFromDate != null
                                      ? Text(DateFormat('dd/MM/yyyy').format(
                                      serreq.salesManagerHomeScreenSelectedFromDate!))
                                      : Text("From Date",
                                          style: GoogleFonts.poppins(
                                            color: grey5454,
                                            fontWeight: FontWeight.w300,
                                            fontSize: 14,
                                          )),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => serreq.salesManagerHomeScreenSelectToDate(context),
                            child: Container(
                              width: width / 2.15,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 16),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    color: blue2C3F,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  serreq.salesManagerHomeScreenSelectedToDate != null
                                      ? Text(DateFormat('dd/MM/yyyy').format(
                                      serreq.salesManagerHomeScreenSelectedToDate!))
                                      : Text("To Date",
                                          style: GoogleFonts.poppins(
                                            color: grey5454,
                                            fontWeight: FontWeight.w300,
                                            fontSize: 14,
                                          )),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16,),
                    ],
                  ),


                /// tab bars all , pick up,,,,,,,,,,,,,,,,,,,,,
                //    Consumer3<MainProvider,Servicerequestcontrollers,ServiceTechProvider>(
                //     builder: (context, provider,serReq, tech,child) {
                //     final selectedCategory = provider.selectedServiceTechCategory;
                //     // provider.clearSearchQuery();\
                //     final isSale = tech.selectedCategoryForServiceTech == "Sale";
                //     final selected = tech.selectedCategoryForServiceTech;
                //     print(selectedCategory+"categoryyyyy");
                //     print(selected+"categoryyyyysa");
                //     return ServiceTechnicianTabBarScreen(
                //       onCategorySelected: (category) {
                //         categoryProvider.setServiceTechCategory(category);
                //
                //       },
                //       ServiceTechAll: selected == "Sale"? serReq.totalRequestsCount:
                //       serReq.totalFacilityCount,
                //       SerivceTechPickedUp:  selected == "Sale"?serReq.pickedupserviceRequestsCount:
                //       serReq.pickedupserviceRequestsFacilityCount,
                //       ServiceTechAwaitingApproval: selected == "Sale"?serReq.awaitingCustomerApprovalCount:
                //      0,
                //       ServiceTechPending: selected == "Sale"?
                //       serReq.pendingServiceRequestsCount:serReq.pendingServiceRequestsFacilityCount,
                //       ServiceTechInProgress:
                //       selected == "Sale"?serReq.inprogressserviceRequestsCount:
                //       serReq.inprogressserviceRequestsFacilityCount,
                //       ServiceTechPostPoned:  selected == "Sale"?
                //       serReq.postponedserviceRequestsCount:
                //       serReq.postponedserviceRequestsFacilityCount,
                //       ServiceTechServiced:
                //       selected == "Sale"?serReq.serviceRequestsCount:
                //       serReq.serviceRequestsFacilityCount,
                //       ServiceTechReturn:  selected == "Sale"?
                //       serReq.returnedRequestsCount:
                //       serReq.returnedRequestsFacilityCount,
                //       ServiceTechCompleted: selected == "Sale"
                //           ? serReq.completedRequestsCount:serReq.completedRequestsFacilityCount
                //       ,
                //       selectedCategory: selectedCategory,isSale:isSale
                //
                //     );
                //   }
                // ),

                /// new tabs

                Consumer2<MainProvider,ServiceTechProvider>(
                  builder: (context3,mainPro,srPro,child) {
                    final selectedCategory = mainPro.selectedServiceTechCategory;
                    final isSale = srPro.selectedCategoryForServiceTech == "Sale";

                    return ServiceTechnicianTabBarScreen(
                        onCategorySelected: (category) async {
                          categoryProvider.setServiceTechCategory(category);
                          final serviceRequestPro = Provider.of<Servicerequestcontrollers>(context, listen: false);
                          print("ssssssssssssss $category");
                          await serviceRequestPro.fetchAllServiceRequests(widget.userRegionId,
                              categoryToRequestStatus(category),srPro.selectedCategoryForServiceTech);

                        }, selectedCount:serviceRequestPro.allServiceRequests.length , selectedCategory: selectedCategory,isSale:isSale
                    );
                  }
                ),

                Expanded(
                  child: Consumer2<MainProvider,ServiceTechProvider>(
                    builder: (context, provider,tech, child) {
                      final selectedCategory = provider.selectedServiceTechCategory;
                      return ServiceTechTabAll(userId: widget.userId,
                            userName: widget.userName,
                            userPhone: widget.userPhone,
                            userRouteNumber: widget.userRouteNumber,
                            userRegionId: widget.userRegionId,
                            userRegion: widget.userRegion,
                            userDesignation: widget.userDesignation,userPhoto: widget.userPhoto,
                        selectedStatus:categoryToRequestStatus(provider.selectedServiceTechCategory),);

                      //   getContentForSelectedCategoryForServiceTechnician(selectedCategory, context, widget.userId,
                      //     widget.userName,
                      //    widget.userPhone,
                      //    widget.userRouteNumber,
                      //    widget.userRegionId,
                      //    widget.userRegion,
                      //    widget.userDesignation,widget.userPhoto,
                      // );
                    },
                  ),),

              ],
            );
          }),
        ),
      ),
    );
  }
}


// Widget getContentForSelectedCategoryForServiceTechnician(String category,BuildContext context,  String userName,
// String userId,
// String userPhone,
// String userRouteNumber,
// String userRegionId,
// String userRegion,
// String userDesignation,
// String userPhoto,
//     ) {
//
//   switch (category) {
//     case "All":
//       return  ServiceTechTabAll(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto, selectedStatus: '',);
//     case "Picked Up":
//       return ServiceTechTabBodyScreenPickedUp(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Awaiting Approval":
//       return ServiceTechTabBodyScreenAppraisal(userId: userId,
//           userName: userName,
//           userPhone: userPhone,
//           userRouteNumber: userRouteNumber,
//           userRegionId: userRegionId,
//           userRegion: userRegion,
//           userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Pending":
//       return  ServiceTechTabBodyScreenPending(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     case "In Progress":
//       return  ServiceTechTabBodyScreenInProgress(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Postponed":
//       return  ServiceTechTabBodyScreenInPostponed(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Serviced":
//       return  ServiceTechTabBodyScreenInServiced(userId: userId,
//           userName: userName,
//           userPhone: userPhone,
//           userRouteNumber: userRouteNumber,
//           userRegionId: userRegionId,
//           userRegion: userRegion,
//           userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Return":
//       return  ServiceTechTabBodyScreenInReturned(userId: userId,
//           userName: userName,
//           userPhone: userPhone,
//           userRouteNumber: userRouteNumber,
//           userRegionId: userRegionId,
//           userRegion: userRegion,
//           userDesignation: userDesignation,userPhoto: userPhoto);
//      case "Completed":
//       return  ServiceTechTabBodyScreenInCompleted(userId: userId,
//           userName: userName,
//           userPhone: userPhone,
//           userRouteNumber: userRouteNumber,
//           userRegionId: userRegionId,
//           userRegion: userRegion,
//           userDesignation: userDesignation,userPhoto: userPhoto);
//     default:
//       return  ServiceTechTabAll(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto, selectedStatus: '',);
//   }
// }


