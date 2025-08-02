




import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../../Customer Care (Web)/Controllers/activityLogsProvider.dart';
import '../../../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import '../../../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../../../Customer Care (Web)/modalClass/modals.dart';
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import '../../../../Customer Care (Web)/views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import '../../../widgets/widget_for_customer_care_manager.dart';

class PhoneordersForAssignedtabs extends StatefulWidget {
  PhoneordersForAssignedtabs({super.key});

  @override
  State<PhoneordersForAssignedtabs> createState() => _PhoneordersForAssignedtabsState();
}

class _PhoneordersForAssignedtabsState extends State<PhoneordersForAssignedtabs> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT = ScrollController();

  @override



  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("PHONEORDER",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingTaskPhoneOrderCount();
    });
  }
  Widget build(BuildContext context) {


    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Consumer<PendingTasksProvider>(
          builder: (context, provider, child) {
            return Expanded(
              child: Column(
                children: [
                  sizedBoxHT8,
                  Consumer<PendingTasksProvider>(
                    builder: (context, value, child) {

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: height / 16.5,
                            width: width / 5.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Total Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    text: value.pendingTaskDocCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 16.5,
                            width: width / 5.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Delivered Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    // text: deliveredCount,
                                    text: value.phoneOrders_DeliveredCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 16.5,
                            width: width / 4.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Pending Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    // text: pendingCount,
                                    text: value.phoneOrders_PendingCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 16.5,
                            width: width / 5.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Cancelled Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    // text: cancelledCount,
                                    text: value.phoneOrders_CancelledCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          InkWell(
                            onTap: () {
                              value.exportActivityReportToExcel("PHONEORDER");
                            },
                            child: Container(
                              height: height / 16.5,
                              width: width / 8.5,
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2)),
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 4)),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset("assets/images/excel icon.png",
                                      scale: 4.5),
                                  sizedBoxWT5,
                                  Text_Widget(
                                      text: "Download",
                                      fontSize: width / 108,
                                      fontweight: wt500,
                                      color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  sizedBoxHT8,
                  Flexible(
                    fit: FlexFit.tight,
                    child: Container(
                      height: height / 1.2,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [

                          Container(
                            height: height/1.65,
                            // color: Colors.green,
                            child: Consumer3<PendingTasksProvider, CustomerCareWebMainProvider, ActivityLogsProvider>(
                              builder: (context, val, val2, val3, child) {
                                return SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Expanded(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              // Header Row
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: tableblue,
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                height: 54,
                                                child: Row(
                                                  children: [
                                                    SizedBox(
                                                      width: width / 19,
                                                      child: Text(
                                                        "SL.No",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 8,
                                                      child: Text(
                                                        "Region",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Text(
                                                        "Route",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Text(
                                                        "Agent Name",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 7,
                                                      child: Text(
                                                        "Customer type",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Customer Name",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Text(
                                                        "Customer ID",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Text(
                                                        "Mobile Number",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9.5,
                                                      child: Text(
                                                        "Service Day",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9.5,
                                                      child: Text(
                                                        "DSR Bottles",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Text(
                                                        "Building Name",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 8,
                                                      child: Text(
                                                        "Floor Number",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Text(
                                                        "Room Number",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 6,
                                                      child: Text(
                                                        "Products",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 6,
                                                      child: Text(
                                                        "Quantity",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Payment Type",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Urgent Order",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Date Of Order",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Time Of Order",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Customer Message",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Assigned To",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Date Of Delivery",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: width / 10,
                                                      child: Text(
                                                        "Edit",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                    // Delivery Status Header
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            "Delivery Status",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width / 120,
                                                            ),
                                                          ),
                                                          const SizedBox(width: 8),
                                                          Image.asset(
                                                            "assets/images/sort icon.png",
                                                            scale: height / 125,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              // Data Rows
                                              Consumer<PendingTasksProvider>(
                                                builder: (context, tValue, _) {
                                                  if (tValue.isLoadingFetchpendingTask) {
                                                    return Container(
                                                      height: height / 2,
                                                      width: width,
                                                      alignment: Alignment.center,
                                                      child: const Column(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Center(
                                                            child: CircularProgressIndicator(color: Colors.blue),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  } else if (tValue.pendingTaskList.isEmpty) {
                                                    return Container(
                                                      height: height / 2,
                                                      width: width,
                                                      alignment: Alignment.center,
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Text(
                                                            "No records found",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black54,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width / 80,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  } else {
                                                    return SizedBox(
                                                      child: Column(
                                                        children: List.generate(tValue.pendingTaskList.length, (index) {
                                                          var activity = tValue.pendingTaskList[index];
                                                          Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                                          // Collect all products with non-zero quantities
                                                          List<Map<String, dynamic>> productsList = [];

                                                          // Accessories
                                                          for (var product in val2.accessoriesListNew) {
                                                            var matchedProduct = activity.productModel.firstWhere(
                                                                  (p) => p.productID == product.productId,
                                                              orElse: () => SelectedProduct(
                                                                  productID: '',
                                                                  productName: '',
                                                                  productCategory: '',
                                                                  price: '',
                                                                  quantity: 0),
                                                            );
                                                            if (matchedProduct.quantity > 0) {
                                                              productsList.add({
                                                                'name': product.productName,
                                                                'quantity': matchedProduct.quantity.toString(),
                                                              });
                                                            }
                                                          }

                                                          // Pet Bottles
                                                          for (var product in val2.petBottlesListNew) {
                                                            var matchedProduct = activity.productModel.firstWhere(
                                                                  (p) => p.productID == product.productId,
                                                              orElse: () => SelectedProduct(
                                                                  productID: '',
                                                                  productName: '',
                                                                  productCategory: '',
                                                                  price: '',
                                                                  quantity: 0),
                                                            );
                                                            if (matchedProduct.quantity > 0) {
                                                              productsList.add({
                                                                'name': product.productName,
                                                                'quantity': matchedProduct.quantity.toString(),
                                                              });
                                                            }
                                                          }

                                                          // Five Gallon
                                                          for (var product in val2.fiveGallonListNew) {
                                                            var matchedProduct = activity.productModel.firstWhere(
                                                                  (p) => p.productID == product.productId,
                                                              orElse: () => SelectedProduct(
                                                                  productID: '',
                                                                  productName: '',
                                                                  productCategory: '',
                                                                  price: '',
                                                                  quantity: 0),
                                                            );
                                                            if (matchedProduct.quantity > 0) {
                                                              productsList.add({
                                                                'name': product.productName,
                                                                'quantity': matchedProduct.quantity.toString(),
                                                              });
                                                            }
                                                          }

                                                          // Coupense
// Coupense
                                                          for (var product in val2.couponsListNewForPhoneOrder) {
                                                            var matchedProduct = activity.productModel.firstWhere(
                                                                  (p) => p.productID == product.couponId,
                                                              orElse: () => SelectedProduct(
                                                                productID: '',
                                                                productName: '',
                                                                productCategory: '',
                                                                price: '',
                                                                quantity: 0,
                                                              ),
                                                            );
                                                            if (matchedProduct.quantity > 0) {
                                                              productsList.add({
                                                                'name': product.name,
                                                                'quantity': matchedProduct.quantity.toString(),
                                                              });
                                                            }
                                                          }

                                                          return Container(
                                                            decoration: BoxDecoration(color: colorRow),
                                                            child: Row(
                                                              children: [
                                                                Container(
                                                                  width: width / 19,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    (activity.sl).toString(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 8,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerRegion,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerRoute,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.agentName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 7,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerCategory,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerId,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerPhoneNumber.isNotEmpty
                                                                        ? "${activity.customerPhoneNumber[0]}"
                                                                        : "N/A",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9.5,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.deliveryDay,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9.5,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.dsrBottles,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerBuildingName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 8,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerFloorNo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerRoomNo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Products Column
                                                                Container(
                                                                  width: width / 6,
                                                                  alignment: Alignment.centerLeft,
                                                                  height: productsList.isNotEmpty ? null : height / 15,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: productsList.isNotEmpty
                                                                      ? Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: productsList.map((product) {
                                                                      return Padding(
                                                                        padding: const EdgeInsets.symmetric(vertical: 2),
                                                                        child: Text(
                                                                          product['name'],
                                                                          style: GoogleFonts.poppins(
                                                                            color: Colors.black,
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: width / 140,
                                                                          ),
                                                                          overflow: TextOverflow.ellipsis,
                                                                        ),
                                                                      );
                                                                    }).toList(),
                                                                  )
                                                                      : Text(
                                                                    "No Products",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.grey,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Quantity Column
                                                                Container(
                                                                  width: width / 6,
                                                                  alignment: Alignment.centerLeft,
                                                                  height: productsList.isNotEmpty ? null : height / 15,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: productsList.isNotEmpty
                                                                      ? Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: productsList.map((product) {
                                                                      return Padding(
                                                                        padding: const EdgeInsets.symmetric(vertical: 2),
                                                                        child: Text(
                                                                          product['quantity'],
                                                                          style: GoogleFonts.poppins(
                                                                            color: Colors.black,
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: width / 140,
                                                                          ),
                                                                          textAlign: TextAlign.center,
                                                                        ),
                                                                      );
                                                                    }).toList(),
                                                                  )
                                                                      : Text(
                                                                    "—",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.grey,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.paymentType,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.urgentOrder ? "Yes" : "No",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.date,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.time,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerMessage,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.assignedTo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                        () {
                                                                      if (activity.phoneOrderDeliveryDate == null ||
                                                                          activity.phoneOrderDeliveryDate.isEmpty) {
                                                                        return "N/A";
                                                                      }
                                                                      try {
                                                                        final parsedDate =
                                                                        DateTime.parse(activity.phoneOrderDeliveryDate);
                                                                        return DateFormat('dd-MM-yyyy').format(parsedDate);
                                                                      } catch (e) {
                                                                        print(
                                                                            'Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                                                        return "Invalid Date";
                                                                      }
                                                                    }(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Edit Button
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: InkWell(
                                                                    onTap: () async {
                                                                      val2.updatePhoneOrder(activity);
                                                                      val3.selectedCustomerRegion = activity.customerRegion;
                                                                      val3.selectedCustomerID = activity.customerId;
                                                                      val3.selectedCustomerRouteId = activity.customerRoute;

                                                                      callNext(
                                                                        PhoneOrderPage_CustomerCareWeb(
                                                                          region: activity.customerRegion,
                                                                          cusID: activity.customerId,
                                                                          docID: activity.id,
                                                                          isEdit: true,
                                                                          routeId: activity.customerRoute,
                                                                          cusDsrBottles: activity.customerDsrBottles,
                                                                        ),
                                                                        context,
                                                                      );
                                                                    },
                                                                    child: Container(
                                                                      width: width / 18,
                                                                      height: height / 26,
                                                                      decoration: BoxDecoration(
                                                                        color: Colors.blueAccent,
                                                                        borderRadius: BorderRadius.circular(8),
                                                                      ),
                                                                      child: Center(
                                                                        child: Text_Widget(
                                                                          text: "Edit",
                                                                          fontSize: width / 135,
                                                                          color: Colors.white,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Delivery Status Column
                                                                // Container(
                                                                //   width: width / 9,
                                                                //   height: height / 15,
                                                                //   alignment: Alignment.centerLeft,
                                                                //   padding: EdgeInsets.symmetric(horizontal: 8),
                                                                //   child: Container(
                                                                //     width: width / 18,
                                                                //     height: height / 26,
                                                                //     decoration: BoxDecoration(
                                                                //       color: activity.phoneOrderDeliveryStatus
                                                                //           .trim()
                                                                //           .toLowerCase() ==
                                                                //           "completed"
                                                                //           ? webFC7
                                                                //           : activity.phoneOrderDeliveryStatus
                                                                //           .trim()
                                                                //           .toLowerCase() ==
                                                                //           "pending"
                                                                //           ? tableblue
                                                                //           : webBC8,
                                                                //       borderRadius: BorderRadius.circular(12),
                                                                //     ),
                                                                //     child: Center(
                                                                //       child: Text_Widget(
                                                                //         text: activity.phoneOrderDeliveryStatus,
                                                                //         fontSize: width / 135,
                                                                //         color: Colors.black,
                                                                //         fontweight: FontWeight.w500,
                                                                //       ),
                                                                //     ),
                                                                //   ),
                                                                // ),
                                                                _buildStatusCell(activity, width, height, context, colorRow),



                                                              ],
                                                            ),
                                                          );
                                                        }),
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),


                          PaginationForPendingTaskWidget(callType: "PHONEORDER")
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },

      ),
    );
  }


  Widget _buildStatusCell(ActivityModel activity, double width, double height, BuildContext context, Color colorRow) {
    // Ensure value is one of the allowed statuses, default to "PENDING" if invalid
    String currentStatus = activity.phoneOrderDeliveryStatus.toUpperCase();
    if (!["PENDING", "COMPLETED"].contains(currentStatus)) {
      currentStatus = "PENDING"; // Default fallback
    }

    final List<String> statusOptions = ["PENDING", "COMPLETED"];

    return Center(
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            height: height / 30,
            width: 100,
            decoration: BoxDecoration(color: colorRow),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: currentStatus,
                icon: const Icon(Icons.arrow_drop_down, size: 16),
                iconEnabledColor: Colors.black,
                style: GoogleFonts.poppins(
                  fontSize: width / 145,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                dropdownColor: Colors.white,
                isExpanded: true,
                items: statusOptions.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: value == "PENDING"
                            ? Colors.red.shade100
                            : Colors.green.shade100,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(value, textAlign: TextAlign.center),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null && newValue != currentStatus) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: whiteF4F4,
                        content: SizedBox(
                          height: height / 6,
                          width: width / 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Confirm Status Change",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 17,
                                ),
                              ),
                              sizedBoxHT15,
                              Text(
                                "Change status to \"$newValue\"?",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: black1111,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              sizedBoxHT20,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () => Navigator.pop(context),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(63),
                                        color: clFFFFFF,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Cancel",
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: blue2C3F,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT10,
                                  InkWell(
                                    onTap: () {
                                      Provider.of<PendingTasksProvider>(context, listen: false)
                                          .updatePhoneOrderStatus(activity.id, newValue);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Status changed successfully'),
                                          duration: Duration(seconds: 2),
                                          backgroundColor: Colors.green,
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(63),
                                        color: blue2C3F,
                                      ),
                                      child: Text(
                                        "Confirm",
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16,
                                          color: clFFFFFF,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                },
                selectedItemBuilder: (BuildContext context) {
                  return statusOptions.map<Widget>((String value) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: value == "PENDING"
                            ? Colors.red.shade100
                            : Colors.green.shade100,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        value,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: width / 145,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    );
                  }).toList();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget tableCellText(String text, double width, double height,
      {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: width / 135,
          ),
        ),
      ),
    );
  }

  List<String> _convertActivityModelToList(ActivityModel activity) {
    return [
      activity.sl.toString(),
      activity.id,
      activity.callType,
      activity.complaintBrief,
      activity.createdAt,
      activity.customerId,
      activity.customerMessage,
      activity.customerName,
      activity.customerMainPhoneNumber,
      activity.customerRegion,
      activity.customerRoute,
      activity.date,
      activity.forwardedById,
      activity.agentName,
      activity.issue,
      activity.role,
      activity.time,
      activity.customerBuildingName,
      activity.customerCategory,
      activity.customerDeliveryDay,
      activity.customerFloorNo,
      activity.customerRoomNo,
      activity.vacationFromDate,
      activity.vacationToDate,
      activity.assignedTo,
      activity.deliveryDay,
      activity.dsrShift,
      activity.landMark,
      activity.shiftedDate,
      activity.shiftedBuildingName,
      activity.shiftedBuildingNumber,
      activity.shiftedFloor,
      activity.shiftedLandmark,
      activity.shiftedRoomNo,
      activity.shiftedStreet,
      activity.shiftedRegion,
      activity.shiftedRoute,
      activity.dsrBottles,
      activity.location,
      activity.streetName,
      activity.mainRoad,
      activity.fiveGallon,
      activity.minidispenser
    ];
  }
}

class CustomerStatusBadge extends StatelessWidget {
  final String status;
  final double width;
  final double height;

  const CustomerStatusBadge({
    super.key,
    required this.status,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isDelivered = status.trim().toLowerCase() == "delivered";

    return Container(
      alignment: Alignment.centerLeft,
      height: height / 15,
      child: Container(
        width: width / 18,
        height: height / 26,
        decoration: BoxDecoration(
          color: isDelivered ? webFC7 : webBC8,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text_Widget(
            text: status,
            fontSize: width / 135,
            color: Colors.black,
            fontweight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

