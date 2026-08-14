import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';

class ComplaintCategoryScreen extends StatelessWidget {
  String addedBy;
   ComplaintCategoryScreen({super.key,required this.addedBy});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: clFFFFFF, boxShadow: [
      BoxShadow(
          spreadRadius: -4,
          color: Color(0xff0C0C0D).withOpacity(0.05),
          offset: Offset(0, 4),
          blurRadius: 4),
      BoxShadow(
          spreadRadius: -8,
          color: Color(0xff0C0C0D).withOpacity(0.10),
          offset: Offset(0, 16),
          blurRadius: 16),
    ]),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Consumer<AdminProvider>(builder: (context34, value, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text_Widget(
                  text: "Complaints Category",
                  fontSize: 22,
                  fontweight: wt500,
                  color: black1111,
                ),
              ),
              const SizedBox(
                height: 26,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: LayoutBuilder(
                  builder: (context3, constraints) {
                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      children: [
                        ...value.complaintCategoryList.map((complaint) {
                          bool isSelected = value.selectedComplaintId ==
                              complaint.complaintId;
                          return GestureDetector(
                            onTap: () => value.toggleComplaintSelection(
                                complaint.complaintId),
                            child: Container(
                              width: 210,
                              alignment: Alignment.center,
                              height: 48,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 10),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(

                                    child: Text(
                                      complaint.complaintName,
                                      style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: black1111),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (isSelected)
                                    Row(
                                      children: [
                                        if (value.canEdit('complaint_category')) ...[
                                          const SizedBox(width: 5),
                                          _buildActionButton(
                                            icon: "assets/web/icons/editbutton.png",
                                            onPressed: () =>
                                                value.editComplaintCategory(complaint),
                                          ),
                                        ],
                                        if (value.canDelete('complaint_category')) ...[
                                          const SizedBox(width: 5),
                                          _buildActionButton(
                                            icon: "assets/web/icons/deletebutton.png",
                                            onPressed: () =>
                                                showDeleteConfirmationDialog(
                                                    context,
                                                    complaint.complaintId,
                                                    "deleteComplaint",
                                                    addedBy),
                                          ),
                                        ],
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),

                    //     SizedBox(
                    //       width: 290,
                    //       height: 48,
                    //       child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //         children: [
                    //           Expanded(
                    //             child: TextField(
                    //               style: GoogleFonts.poppins(
                    //               fontSize: 16,
                    // fontWeight: FontWeight.w500,
                    // color: black1111),
                    //               controller: value.complaintNameController,
                    //               decoration:  InputDecoration(
                    //                 filled: true,
                    //                 fillColor: greyF4F5,
                    //                 hintText: 'Enter New Category',
                    //                 hintStyle: GoogleFonts.poppins(
                    //                     fontSize: 12,
                    //                     fontWeight: FontWeight.w400,
                    //                     color: grey5D5D),
                    //                 border:InputBorder.none
                    //               ),
                    //             ),
                    //           ),
                    //           const SizedBox(width: 8),
                    //
                    //           // Consumer<AdminProvider>(
                    //           //   builder: (context45,adminPro,child) {
                    //           //     return SizedBox(
                    //           //       height: 48,
                    //           //       child: FloatingActionButton(
                    //           //         backgroundColor: clFFFFFF,
                    //           //         onPressed: () {
                    //           //           if (value.complaintNameController.text
                    //           //               .trim()
                    //           //               .isEmpty) {
                    //           //             ScaffoldMessenger.of(context)
                    //           //                 .showSnackBar(
                    //           //               const SnackBar(
                    //           //                 content: Text_Widget(
                    //           //                   text:
                    //           //                       "Complaint category cannot be empty!",
                    //           //                   fontSize: 14,
                    //           //                   color: whiteFFFF,
                    //           //                   fontweight: FontWeight.w400,
                    //           //                 ),
                    //           //                 backgroundColor: Colors.red,
                    //           //               ),
                    //           //             );
                    //           //             return;
                    //           //           }
                    //           //
                    //           //           if (adminPro.editingComplaintId?.isNotEmpty ?? false) {
                    //           //
                    //           //             adminPro.addComplaintCategory(context, false, adminPro.editingComplaintId!, addedBy);
                    //           //           } else {
                    //           //             adminPro.addComplaintCategory(context, true, "", addedBy);
                    //           //           }
                    //           //           adminPro.clearComplaintCategory();
                    //           //
                    //           //         },
                    //           //         shape: const CircleBorder(
                    //           //
                    //           //             side: BorderSide(color: blue3F9D)),
                    //           //         child: (adminPro.editingComplaintId != null &&
                    //           //             adminPro.editingComplaintId!.isNotEmpty)
                    //           //             ? const Text_Widget(
                    //           //                 text: "Save",
                    //           //                 fontSize: 14,
                    //           //                 fontweight: FontWeight.w500,
                    //           //                 color: violet3F9D,
                    //           //               )
                    //           //             :  const Icon(
                    //           //         Icons.add,
                    //           //                 size: 30,
                    //           //                 color: blue3F9D,
                    //           //               ),
                    //           //       ),
                    //           //     );
                    //           //   }
                    //           // ),
                    //         ],
                    //       ),
                    //     ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

Widget _buildActionButton(
    {required String icon, required VoidCallback onPressed}) {
  return GestureDetector(
    onTap: onPressed,
    child: Container(
      height: 35,
      width: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: black1111),
      ),
      child:  Image.asset(icon, scale: 4),
    ),
  );
}
