import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddJobRollScreen extends StatelessWidget {
  String addedByName;
  AddJobRollScreen({
    super.key,required this.addedByName
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Consumer<AdminProvider>(builder: (context, value, child) {
          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset:
                            const Offset(0, 4), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Add Job Role",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Wrap(
                        spacing: 16, // Space between containers horizontally
                        runSpacing: 16, // Space between rows
                        children: value.jobRollModelList.map((jobRoll) {
                          print(jobRoll.jobRollTitle);
                          print("jobRoll.jobRollTitle");
                          bool isSelected =
                              value.selectedJobRollId == jobRoll.jobRollId;
                          return GestureDetector(
                            onTap: () {
                              value.toggleJobRollSelection(jobRoll.jobRollId);
                            },
                            child: Container(
                              width: 250, // Fixed width
                              height: 60,
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 10),
                              child: Row(
                                mainAxisSize: MainAxisSize.min, // Wrap content
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      jobRoll.jobRollTitle,
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          fontFamily:
                                              GoogleFonts.poppins().fontFamily),
                                      overflow: TextOverflow.ellipsis,
                                      softWrap: true,
                                    ),
                                  ),



                                  if (isSelected)


                                    (jobRoll.jobRollTitle != "Customer Care" &&
                                        jobRoll.jobRollTitle != "Sales Manager" &&
                                        jobRoll.jobRollTitle != "Sales Executive")
                                        ? Row(
                                      children: [
                                        sizedBoxWT5,
                                        if (value.canEdit('add_job_role'))
                                          Opacity(
                                            opacity: isSelected ? 1 : 0,
                                            child: Container(
                                              height: 35,
                                              width: 35,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(color: black1111),
                                              ),
                                              child: IconButton(
                                                style: IconButton.styleFrom(
                                                  backgroundColor: whiteFFFF,
                                                ),
                                                onPressed: () {
                                                  value.editJobRollForAdmin(context, jobRoll.jobRollId);
                                                },
                                                icon: Image.asset(
                                                  "assets/web/icons/editbutton.png",
                                                  scale: 4,
                                                ),
                                              ),
                                            ),
                                          ),
                                        if (value.canEdit('add_job_role') && value.canDelete('add_job_role'))
                                          sizedBoxWT5,
                                        if (value.canDelete('add_job_role'))
                                          Opacity(
                                            opacity: isSelected ? 1 : 0,
                                            child: Container(
                                              height: 35,
                                              width: 35,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(color: black1111),
                                              ),
                                              child: IconButton(
                                                style: IconButton.styleFrom(
                                                  backgroundColor: whiteFFFF,
                                                ),
                                                onPressed: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      return AlertDialog(
                                                        title: const Text("Confirm Delete"),
                                                        content: const Text(
                                                            "Are you sure you want to delete this jobRole?"),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () {
                                                              Navigator.of(context).pop();
                                                            },
                                                            child: const Text("Cancel"),
                                                          ),
                                                          TextButton(
                                                            onPressed: () {
                                                              value.deleteJobRoll(jobRoll.jobRollId);
                                                              back(context);
                                                              ScaffoldMessenger.of(context).showSnackBar(
                                                                const SnackBar(
                                                                  content: Text("Successfully deleted!"),
                                                                  backgroundColor: Colors.red,
                                                                  duration: Duration(seconds: 2),
                                                                ),
                                                              );
                                                            },
                                                            child: const Text("OK"),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  );
                                                },
                                                icon: Image.asset(
                                                  "assets/web/icons/deletebutton.png",
                                                  scale: 4,
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    )
                                        : const SizedBox(width: 0, height: 0),

                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
                Builder(builder: (context) {
                  bool isEditing = value.editingJobRollId != null && value.editingJobRollId!.isNotEmpty;
                  bool canPerform = isEditing ? value.canEdit('add_job_role') : value.canAdd('add_job_role');
                  if (!canPerform) return const SizedBox.shrink();
                  return Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        width: 300,
                        child: TextField(
                          controller: value.jobRollNameController,
                          decoration: const InputDecoration(
                            filled: true,
                            fillColor: greyF4F5,
                            border:
                                OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter New JobRole',
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        child: FloatingActionButton(
                          backgroundColor: whiteFFFF,
                          onPressed: () {
                            if (value.jobRollNameController.text.trim().isEmpty) {

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(backgroundColor:Colors.red,content: Text('Please enter a job role')),
                              );
                              return ;
                            }
                            if (value.editingJobRollId?.isNotEmpty ?? false) {
                              value.addJobRollsForAdmin(
                                  context, "EDIT", value.editingJobRollId ?? "");
                            } else {
                              value.addJobRollsForAdmin(context, "NEW", "");
                            }

                            value.clearJobRollForAdmin();
                            value.editingJobRollId = "";
                          },
                          shape: const CircleBorder(side: BorderSide(color: blue3F9D)),
                          child: (value.editingJobRollId != null &&
                                  value.editingJobRollId!.isNotEmpty)
                              ? const Text_Widget(
                                  text: "Save",
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: violet3F9D,
                                )
                              : const Icon(
                                  Icons.add,
                                  color: blue3F9D,
                                  size: 30,
                                ),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          );
        }),
      ),
    );
  }
}
