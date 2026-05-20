import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../Profile/complaintRegistrationScreen.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class PreviousComplaintPage extends StatelessWidget {
  PreviousComplaintPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Previous Complaints',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor: Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Consumer<CustomerProvider>(
                          builder: (context23, custPro, child) {
                        return custPro.isServiceRequestLoading
                            ? const Center(child: CircularProgressIndicator())
                            : custPro.customerServiceRequests.isEmpty
                                ? const Center(
                                    child: Text('No Complaints Available'))
                                : ListView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount:
                                        custPro.customerServiceRequests.length,
                                    itemBuilder: (context, index) {
                                      // Check for serviced status at index 1
                                      var item = custPro
                                          .customerServiceRequests[index];
                                      bool isServiced =
                                          item.requestStatus == "SERVICED";

                                      return Container(
                                        margin: EdgeInsets.only(bottom: 12),
                                        padding: EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(23),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.1),
                                              spreadRadius: 2,
                                              blurRadius: 5,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // Image
                                            // ClipRRect(
                                            //   borderRadius: BorderRadius.circular(15),
                                            //   child: Image.memory(
                                            //     item.serviceProductImage!,
                                            //     width: 40,
                                            //     height: 40,
                                            //     fit: BoxFit.cover,
                                            //   )
                                            // ),
                                            if (item.servicePhoto !=
                                                    null &&
                                                item.servicePhoto
                                                    .isNotEmpty)
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                child: Image.network(
                                                  item.servicePhoto,
                                                  width: 40,
                                                  height: 40,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      const Icon(
                                                    Icons.image_not_supported,
                                                    size: 40,
                                                  ),
                                                ),
                                              ),

                                            SizedBox(width: 12),
                                            // Content
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        item.complaintTitle,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: Colors.blue,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: width / 25,
                                                        ),
                                                      ),
                                                      Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                          horizontal: 8,
                                                          vertical: 4,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: isServiced
                                                              ? Colors.green
                                                                  .withOpacity(
                                                                      0.1)
                                                              : Colors.orange
                                                                  .withOpacity(
                                                                      0.1),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(13),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Text(
                                                              item.requestStatus,
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                color: isServiced
                                                                    ? Colors
                                                                        .green
                                                                    : Colors
                                                                        .orange,
                                                                fontSize:
                                                                    width / 32,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                            SizedBox(width: 4),
                                                            Image.asset(
                                                              isServiced
                                                                  ? "assets/serviceIcon.png"
                                                                  : "assets/pendingImage.png",
                                                              scale: 4,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  // Text(
                                                  //   name[index],
                                                  //   style: GoogleFonts.poppins(
                                                  //     color: Colors.black,
                                                  //     fontWeight: FontWeight.w500,
                                                  //     fontSize: width / 30,
                                                  //   ),
                                                  // ),
                                                  // SizedBox(height: 4),
                                                  Text(
                                                    item.complaintDetails,
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: width / 32,
                                                    ),
                                                  ),
                                                  SizedBox(height: 8),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: width / 2.99),
                                                    child: Text(
                                                      '${DateFormat('dd MMM yyyy  hh:mm a').format(item.createdDate.toDate())}',
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.grey,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 34,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            // Register Complaint button
            // Padding(
            //   padding: const EdgeInsets.all(12.0),
            //   child: Consumer<Servicerequestcontrollers>(
            //       builder: (context1, serviceRequest, _) {
            //     return ElevatedButton(
            //       onPressed: () {
            //         serviceRequest.clearRequestControllers();
            //         back(context);
            //         // callNext(ComplaintRegistrationScreen(), context);
            //         // Register Complaint logic here
            //       },
            //       style: ElevatedButton.styleFrom(
            //         padding: EdgeInsets.symmetric(
            //             horizontal: width / 4.34, vertical: 15),
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(25),
            //         ),
            //         backgroundColor: blue2C3F,
            //       ),
            //       child: Text(
            //         "Register Complaint",
            //         style: GoogleFonts.poppins(
            //           color: Colors.white,
            //           fontWeight: FontWeight.w600,
            //           fontSize: width / 25,
            //         ),
            //       ),
            //     );
            //   }),
            // ),
          ],
        ),
      ),
    );
  }
}

class PreviousCustomerComplaintPage extends StatelessWidget {
  const PreviousCustomerComplaintPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Previous Complaints',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor: Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Consumer<CustomerProvider>(
                          builder: (context23, custPro, child) {
                        return custPro.isLoadingComplaints
                            ? const Center(child: CircularProgressIndicator())
                            : custPro.customerComplaintsList.isEmpty
                                ? const Center(
                                    child: Text('No Complaints Available'))
                                : ListView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount:
                                        custPro.customerComplaintsList.length,
                                    itemBuilder: (context, index) {
                                      // Check for serviced status at index 1
                                      var item =
                                          custPro.customerComplaintsList[index];
                                      print(item.callTypeStatus);
                                      print("dfdfdfdfdfdsf");
                                      bool isServiced =
                                          item.callTypeStatus.toLowerCase() ==
                                              "completed";

                                      return Container(
                                        margin: EdgeInsets.only(bottom: 12),
                                        padding: EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(23),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.1),
                                              spreadRadius: 2,
                                              blurRadius: 5,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            if (item.imageUrl.isNotEmpty)
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                child: Image.network(
                                                  item.imageUrl,
                                                  width: 40,
                                                  height: 40,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
                                                    return const Icon(
                                                        Icons.broken_image,
                                                        size: 40);
                                                  },
                                                  loadingBuilder: (context,
                                                      child, loadingProgress) {
                                                    if (loadingProgress == null)
                                                      return child;
                                                    return const SizedBox(
                                                      width: 40,
                                                      height: 40,
                                                      child: Center(
                                                          child:
                                                              CircularProgressIndicator(
                                                                  strokeWidth:
                                                                      2)),
                                                    );
                                                  },
                                                ),
                                              ),

                                            SizedBox(width: 12),
                                            // Content
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        item.complaintType,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: Colors.blue,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: width / 25,
                                                        ),
                                                      ),
                                                      Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                          horizontal: 8,
                                                          vertical: 4,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: isServiced
                                                              ? Colors.green
                                                                  .withOpacity(
                                                                      0.1)
                                                              : Colors.orange
                                                                  .withOpacity(
                                                                      0.1),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(13),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Text(
                                                              item.callTypeStatus,
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                color: isServiced
                                                                    ? Colors
                                                                        .green
                                                                    : Colors
                                                                        .orange,
                                                                fontSize:
                                                                    width / 32,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                            SizedBox(width: 4),
                                                            Image.asset(
                                                              isServiced
                                                                  ? "assets/serviceIcon.png"
                                                                  : "assets/pendingImage.png",
                                                              scale: 4,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  // Text(
                                                  //   name[index],
                                                  //   style: GoogleFonts.poppins(
                                                  //     color: Colors.black,
                                                  //     fontWeight: FontWeight.w500,
                                                  //     fontSize: width / 30,
                                                  //   ),
                                                  // ),
                                                  // SizedBox(height: 4),
                                                  Text(
                                                    item.complaintDetails,
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: width / 32,
                                                    ),
                                                  ),
                                                  SizedBox(height: 8),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: width / 2.99),
                                                    child: Text(
                                                      '${DateFormat('dd MMM yyyy  hh:mm a').format(item.addedDate)}',
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.grey,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 34,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
