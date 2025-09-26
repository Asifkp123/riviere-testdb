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
    return Container(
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
              SizedBox(width: 12,),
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
                        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                        margin: EdgeInsets.only(bottom: 10,),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Demo customer message customer message cuss",overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color:Colors.black,
                              fontWeight: FontWeight.w400,
                              fontSize: 15,

                            ),),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  color: Colors.cyan,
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
                                           SizedBox(width: 30),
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
                                          Icon(Icons.calendar_month, color: black5454,size: 14,),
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
                                 SizedBox(width: 50,),
                                 Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.person_outline,color: black5454,size: 14,),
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
                                        Icon(Icons.access_time_rounded,color: black5454,size: 14,),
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
            SizedBox(width: 12,),
            /// RIGHT PANEL - Task details
            Expanded(
              flex: 3,
              child: Consumer<PendingTasksProvider>(
                  builder: (context11,val,child) {
                    return _buildDetailsCard(val.pendingTaskList[val.selectedTaskIndex]);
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
    );
  }

  /// DETAILS CARD
  Widget _buildDetailsCard(ActivityModel task) {
    return Consumer<PendingTasksProvider>(
        builder: (context12,val,child) {
        return Card(
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.customerName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(),
                _buildDetailRow("Phone", task.customerMainPhoneNumber),
                _buildDetailRow("Address", "jgjgjgygyu"),
                _buildDetailRow("Route", task.customerRoute),
                _buildDetailRow("Region", task.customerRegion),
                _buildDetailRow("Status", task.customerStatus),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text("$label:")),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

