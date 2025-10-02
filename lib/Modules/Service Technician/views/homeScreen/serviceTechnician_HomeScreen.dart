import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/profileScreenforSalesTechnician.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/scanQr_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceReport_Screen.dart';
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



class ServiceTechnicianHomeScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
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
                  callNext(ProfileScreenForServiceTechnician(userId: userId,userName: userName,userPhone: userPhone,), context);
                },
                child:  const CircleAvatar(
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
                      text: userName,
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: blue2C3F,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                  ),
                   Row(
                    children: [
                      Text_Widget(
                          text:userPhone ,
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

            Consumer<Servicerequestcontrollers>(builder:
                (context5, servTechPro, child) {
              return IconButton(
                onPressed: (){
                  DateTime day=DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                  servTechPro.clearDateControllers();
                  servTechPro.fetchServiceReports(userRegionId,firstDate,endDate);
                  print("Service Report Button clicked");
                  callNext(ServiceReportScreen(userRoute: userRouteNumber,status: 'ALL',userRegion: userRegion,
                    userRegionId: userRegionId,), context);
                },
                  icon: Image.asset("assets/images/report.png",scale: 4,color:blue2C3F,));
            }
          ),
              Consumer<Servicerequestcontrollers>(
                builder: (context24, serReq, child) =>
                    IconButton(
                  onPressed: () {
                     serReq.markAllViewed(userId);
                    callNext(
                      NotificationscreenServiceTech(serviceTechid: userId,userRouteNumber: userRouteNumber,userRegion: userRegion,),
                      context,
                    );
                  },
                  icon: serReq.unviewedCount > 0
                ? Badge.count(
                  backgroundColor: Colors.red,
                  count: serReq.unviewedCount,
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    size: 24,
                    color: blue2C3F,
                  ),
                )
                    : const Icon(
                Icons.notifications_none_rounded,
                size: 24,
                color: blue2C3F,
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
                                  text:serviceRequestPro.totalServiceProductsCount.toString() ,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF0596FD),
                                      Color(0xFF007FE6),
                                      Color(0xFF0075E1),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                const Text_Widget(
                                  text: "Total",
                                  fontSize: 12,
                                  fontweight: FontWeight.w500,
                                  color: blue017A,
                                ),
                                const SizedBox(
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
                                  text: serviceRequestPro.totalServicedCount.toString(),
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF00CF75),
                                      Color(0xFF00BC5E),
                                      Color(0xFF009E2D),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                const Text_Widget(
                                  text: "Serviced",
                                  fontSize: 12,
                                  fontweight: FontWeight.w500,
                                  color: green01AD,
                                ),
                                const SizedBox(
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
                                  text: serviceRequestPro.totalPendingCount.toString(),
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFF8BA00),
                                      Color(0xFFF6A900),
                                      Color(0xFFF29200),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                const Text_Widget(
                                  text: "Pending",
                                  fontSize: 12,
                                  fontweight: FontWeight.w500,
                                  color: yellowF49D,
                                ),
                                const SizedBox(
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
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: TextField(
                                      readOnly: false, // default
                                      focusNode: FocusNode(),
                                      onChanged: (value) {
                                        serreq.filterServiceRequests(value);
                                      },
                                      decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.only(bottom: 11),
                                      filled: true,
                                      fillColor: Colors.white,
                                      hintText: "Search Serial Number",
                                      hintStyle: GoogleFonts.poppins(
                                      textStyle: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey,
                                      ),
                                      ),
                                      prefixIcon: const Icon(
                                      Icons.search,
                                      color: Colors.black,
                                      size: 24,
                                      ),
                                      suffixIcon: null, // default: no suffix icon
                                      border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                      color: Colors.white,
                                      width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                      color: Colors.white,
                                      width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                      color: Colors.white,
                                      width: 1,
                                      ),
                                      ),
                                      ),
                                      ),
                        ),
                      ),
                    if(mainPro.selectedServiceTechCategory=="Serviced"||mainPro.selectedServiceTechCategory=="Return")
                    InkWell(
                      onTap: () {
                        final now = DateTime.now();
                        serreq.toggleDateRowVisibilityHomeScreen();
                        serreq.setHomeFromDate(now);
                        serreq.setHomeToDate(now);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 5),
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
                        serreq.clearSerialNumber();
                          callNext(
                            Barcodescanning(
                              userRegion: userRegion,
                              userDesignation: userDesignation,
                              userRegionId: userRegionId,
                              userRouteNumber: userRouteNumber,
                              userPhoto: userPhoto,
                              userName: userName,
                              userId: userId,
                              userPhone: userPhone,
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
                if (serreq.showDateRowHomeScreen&&(mainPro.selectedServiceTechCategory=="Serviced"||mainPro.selectedServiceTechCategory=="Return"))
                  Column(
                    children: [
                      Consumer2<MainProvider,ServiceTechProvider>(
                          builder: (context3,mainPro,srPro,child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () async {
                                  selectDateDialogue(
                                    context: context,
                                    lastDate: DateTime(2200),
                                    firstDate: DateTime(2025),
                                    initialDate:DateTime.now(),
                                    iconColor: blue3F9D,
                                    onDateSelected: (DateTime selectedDate) async {
                                      DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                      DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                      serreq.setHomeFromDate(selectedDate);
                                      final serviceRequestPro = Provider.of<Servicerequestcontrollers>(context, listen: false);
                                      await serviceRequestPro.fetchAllServiceRequests(userRegionId,
                                       categoryToRequestStatus(mainPro.selectedServiceTechCategory),srPro.selectedCategoryForServiceTech,firstDate,endDate);

                                    },
                                  );
                                      },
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
                                          ? Text(DateFormat('dd-MM-yyyy').format(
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
                                onTap: (){
                                  selectDateDialogue(
                                    context: context,
                                    lastDate: DateTime(2200),
                                    firstDate: DateTime(2025),
                                    initialDate:DateTime.now(),
                                    iconColor: blue3F9D,
                                    onDateSelected: (DateTime selectedDate) async {
                                      if(serreq.salesManagerHomeScreenSelectedFromDate!=null){
                                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                        serreq.setHomeToDate(selectedDate);
                                        final serviceRequestPro = Provider.of<Servicerequestcontrollers>(context, listen: false);
                                        await serviceRequestPro.fetchAllServiceRequests(userRegionId,
                                            categoryToRequestStatus(mainPro.selectedServiceTechCategory),srPro.selectedCategoryForServiceTech,serreq.salesManagerHomeScreenSelectedFromDate!,endDate);

                                      }

                                    },
                                  );

                                   },
                                    // serreq.salesManagerHomeScreenSelectToDate(context),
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
                                          ? Text(DateFormat('dd-MM-yyyy').format(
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
                          );
                        }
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
                          final now = DateTime.now();
                          final firstDate = DateTime(now.year, now.month, now.day);
                          final endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                          serviceRequestPro.hideDateFilter();
                          await serviceRequestPro.fetchAllServiceRequests(userRegionId,
                              categoryToRequestStatus(category),srPro.selectedCategoryForServiceTech,firstDate,endDate);

                        },
                        selectedCount:serviceRequestPro.allServiceRequests.length ,
                        selectedCategory: selectedCategory,isSale:isSale
                    );
                  }
                ),

                Expanded(
                  child: Consumer2<MainProvider,ServiceTechProvider>(
                    builder: (context, provider,tech, child) {
                      return ServiceTechTabAll(userId: userId,
                            userName: userName,
                            userPhone: userPhone,
                            userRouteNumber: userRouteNumber,
                            userRegionId: userRegionId,
                            userRegion: userRegion,
                            userDesignation: userDesignation,userPhoto: userPhoto,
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


