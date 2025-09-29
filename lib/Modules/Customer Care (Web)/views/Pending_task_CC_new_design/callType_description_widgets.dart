// import 'package:flutter/material.dart';
// import 'package:riviere/Constants/myColors.dart';
//
// import '../../modalClass/activityModel.dart';
//
// class PendingTaskCallTypeDescription extends StatelessWidget {
//   const PendingTaskCallTypeDescription({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//
//
//
//     return Scaffold(
//
//       body: Container(
//         width: screenWidth,
//         height: screenHeight,
//         color: clF2F2F2,
//
//         child: Padding(
//           padding: const EdgeInsets.only(left: 8.0, right: 8, top: 8),
//           child: Row(
//             children: [
//               Container(
//                 width: 90,
//                 height: screenWidth,
//                 color: clFFFFFF,
//               ),
//               SizedBox(width: 12,),
//               Container(
//                 width: screenWidth/4,
//                 height: screenHeight,
//                 color: clFFFFFF,
//                 padding: EdgeInsets.only(bottom: 9),
//               ),
//               SizedBox(width: 12,),
//               Expanded(
//                   child: Container(
//                     color: clFFFFFF,
//                   ))
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/myColors.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../modalClass/activityModel.dart';

class PendingTaskCallTypeDescription extends StatelessWidget {

  const PendingTaskCallTypeDescription({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final pendingPro = Provider.of<PendingTasksProvider>(context);
    return Scaffold(
      body: Container(
          width: screenWidth,
          height: screenHeight,
          color: clF2F2F2,
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8, top: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Container(
                  width: 90,
                  height: screenWidth,
                  color: clFFFFFF,
                ),
                const SizedBox(width: 12,),
              /// LEFT PANEL - List of tasks
              Expanded(
                flex: 1,
                child: Consumer<PendingTasksProvider>(
                    builder: (context1,val,child) {
                    return ListView.builder(
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        // final task = val.pendingTaskList[index];
                        final isSelected = index == val.selectedTaskIndex;

                        return Container(
                          height: 140,
                          decoration: BoxDecoration(
                            color: isSelected?stockblue:clFFFFFF,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: isSelected?blue008E:clFFFFFF)
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                          margin: const EdgeInsets.only(bottom: 10,),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Demo customer message customer message cuss",overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.poppins(
                                color:Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 15,

                              ),),
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("#1",
                                              style: GoogleFonts.poppins(
                                                color:black5454,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 12,
                                              ),),
                                             const SizedBox(width: 30),
                                             Text("Phone Order",
                                              style: GoogleFonts.poppins(
                                                color:black5454,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 12,
                                              ),),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(Icons.calendar_month, color: black5454,size: 14,),
                                            Text("22 September 25 ",
                                              style: GoogleFonts.poppins(
                                                color:black5454,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 12,
                                              ),),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                   const SizedBox(width: 50,),
                                   Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.person_outline,color: black5454,size: 14,),
                                          Text("Maria Gomez",
                                            style: GoogleFonts.poppins(
                                              color:black5454,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                            ),),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.access_time_rounded,color: black5454,size: 14,),
                                          Text("10:00 PM",
                                            style: GoogleFonts.poppins(
                                              color:black5454,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                            ),),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      },
                    );
                  }
                ),
              ),
              const SizedBox(width: 12,),
              /// RIGHT PANEL - Task details
              Expanded(
                flex: 3,
                child: Consumer<PendingTasksProvider>(
                    builder: (context11,val,child) {
                      return Container(
                        color: clFFFFFF,
                        padding: const EdgeInsets.only(top: 10, left:12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Customer Message Section
                            _buildCustomerMessageCard(),
                            const SizedBox(height: 10),



                            // Phone Order Details Section
                            _buildPhoneOrderDetailsCard(),
                            const SizedBox(height: 16),

                            // Customer Details Section
                            _buildCustomerDetailsCard(),
                          ],
                        ),
                      );
                    // return val.selectedTaskIndex >= 0 && val.selectedTaskIndex < val.pendingTaskList.length
                    //     ? _buildDetailsCard(val.pendingTaskList[val.selectedTaskIndex])
                    //     : const Center(
                    //   child: Text(
                    //     "Select a task to view details",
                    //     style: TextStyle(color: Colors.grey),
                    //   ),
                    // );
                  }
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerMessageCard() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.blue[600],
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Customer Message',
                    style: GoogleFonts.poppins(
                      color:black5454,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Demo customer message',
                    style: GoogleFonts.poppins(
                      color:black1111,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildPhoneOrderDetailsCard() {
    return Container(
      padding: EdgeInsets.only(bottom: 15),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
            'Phone order Details',
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),

          // Table Header
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric( horizontal: 15),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Products',
                              style: GoogleFonts.poppins(
                                color:black5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                          ),
                           Text(
                            'Quantity',
                            style: GoogleFonts.poppins(
                              color:black5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          // Expanded(
                          //   flex: 2,
                          //   child: Text(
                          //     'Delivery Date',
                          //     style: TextStyle(fontWeight: FontWeight.w600),
                          //     textAlign: TextAlign.center,
                          //   ),
                          // ),
                          // Expanded(
                          //   flex: 2,
                          //   child: Text(
                          //     'Payment Type',
                          //     style: TextStyle(fontWeight: FontWeight.w600),
                          //     textAlign: TextAlign.center,
                          //   ),
                          // ),
                        ],
                      ),
                      _buildOrderRow('Five Gallon Bottle', '2'),
                      _buildOrderRow('220 ml (1 Carton)', '1'),
                      _buildOrderRow('330 ml (1 Carton)', '1'),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildDetailItem('Delivery Date', '24 December 2025'),
                          _buildDetailItem('Payment Type', 'Cash'),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildDetailItem('Urgent Order', 'No'),
                          _buildDetailItem('Added Agent', 'Rashid Ali'),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),

          // Table Rows

        ],
      ),
    );
  }

  Widget _buildOrderRow(String product, String quantity,) {
    return Container(
      padding: const EdgeInsets.only(top: 12, bottom : 12, right: 25),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            product,
            style: const TextStyle(fontSize: 14),
          ),
          Text(
            quantity,
            style: const TextStyle(fontSize: 14),
            textAlign: TextAlign.center,
          ),

        ],
      ),
    );
  }

  Widget _buildCustomerDetailsCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Customer Details',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),

        // First Row
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', 'Dubai')),
            Expanded(child: _buildDetailItem('Route', '102')),
            Expanded(child: _buildDetailItem('Location', 'Demo Location')),
            Expanded(child: _buildDetailItem('Customer Type', 'Residence')),
            Expanded(child: _buildDetailItem('Customer Name', 'Ali Khan')),
          ],
        ),
        const SizedBox(height: 16),

        // Second Row
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', 'J257486')),
            Expanded(child: _buildDetailItem('Mobile Number', '59874562')),
            Expanded(child: _buildDetailItem('Service Day', 'Monday')),
            Expanded(child: _buildDetailItem('DSR Bottles', '5')),
            Expanded(child: _buildDetailItem('Building Name', 'Ak Residence')),
          ],
        ),
        const SizedBox(height: 16),

        // Third Row
        Row(
          children: [
            Expanded(child: _buildDetailItem('Floor Number', '2')),
            Expanded(child: _buildDetailItem('Room Number', '204')),
            const Expanded(child: SizedBox()), // Empty space
            const Expanded(child: SizedBox()), // Empty space
            const Expanded(child: SizedBox()), // Empty space
          ],
        ),
      ],
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}


