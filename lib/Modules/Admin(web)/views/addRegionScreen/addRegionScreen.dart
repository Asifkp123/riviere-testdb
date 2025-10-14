import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';

// class AddRegionScreen2 extends StatelessWidget {
//   AddRegionScreen({
//     super.key,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Padding(
//         padding: const EdgeInsets.only(left: 10.0),
//         child: Consumer<AdminProvider>(builder: (context, value, child) {
//           return Container(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 20, horizontal: 8),
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.1),
//                         spreadRadius: 1,
//                         blurRadius: 2,
//                         offset:
//                             const Offset(0, 4), // changes position of shadow
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: "Add Regions",
//                         fontSize: 22,
//                         fontweight: wt500,
//                         color: black1111,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//                   child: LayoutBuilder(
//                     builder: (context, constraints) {
//                       return Wrap(
//                         spacing: 16, // Space between containers horizontally
//                         runSpacing: 16, // Space between rows
//                         children: value.regionModelList.map((region) {
//                           bool isSelected =
//                               value.selectedRegionId == region.regionId;
//                           return GestureDetector(
//                             onTap: () {
//                               value.toggleRegionSelection(region.regionId);
//                             },
//                             child: Container(
//                               // width: 250,
//                               width: (region.regionName.length * 10)
//                                   .clamp(250, constraints.maxWidth * 0.8)
//                                   .toDouble(),
//                               height: 60,
//                               decoration: BoxDecoration(
//                                 color: blueF3FF,
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               padding: EdgeInsets.symmetric(
//                                   vertical: 12, horizontal: 10),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min, // Wrap content
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Flexible(
//                                     child: Text(
//                                       region.regionName,
//                                       style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.w500,
//                                           fontFamily:
//                                               GoogleFonts.poppins().fontFamily),
//                                       overflow: TextOverflow.ellipsis,
//                                       softWrap: true,
//                                     ),
//                                   ),
//                                   if (isSelected)
//                                     Row(
//                                       children: [
//                                         sizedBoxWT5,
//                                         Opacity(
//                                           opacity: isSelected ? 1 : 0,
//                                           child: Container(
//                                             height: 35,
//                                             width: 35,
//                                             decoration: BoxDecoration(
//                                               shape: BoxShape.circle,
//                                               border:
//                                                   Border.all(color: black1111),
//                                             ),
//                                             child: IconButton(
//                                               style: IconButton.styleFrom(
//                                                 backgroundColor: whiteFFFF,
//                                               ),
//                                               onPressed: () {
//                                                 value.editRegionForAdmin(
//                                                     context, region.regionId);
//                                               },
//                                               icon: Image.asset(
//                                                   "assets/icons/editbutton.png",
//                                                   scale: 4),
//                                             ),
//                                           ),
//                                         ),
//                                         sizedBoxWT5,
//                                         Opacity(
//                                           opacity: isSelected ? 1 : 0,
//                                           child: Container(
//                                             height: 35,
//                                             width: 35,
//                                             decoration: BoxDecoration(
//                                               shape: BoxShape.circle,
//                                               border:
//                                                   Border.all(color: black1111),
//                                             ),
//                                             child: IconButton(
//                                               style: IconButton.styleFrom(
//                                                 backgroundColor: whiteFFFF,
//                                               ),
//                                               onPressed: () {
//                                                 showDeleteConfirmationDialog(
//                                                     context,
//                                                     region.regionId,
//                                                     "deleteRegion",'');
//                                                 // value.deleteRegionForAdmin(region.id);
//                                               },
//                                               icon: Image.asset(
//                                                   "assets/icons/deletebutton.png",
//                                                   scale: 4),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                       );
//                     },
//                   ),
//                 ),
//                 Row(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 16),
//                       width: 300,
//                       child: TextField(
//                         controller: value.regionNameController,
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: greyF4F5,
//                           border:
//                               OutlineInputBorder(borderSide: BorderSide.none),
//                           hintText: 'Enter New Region',
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 50,
//                       child: FloatingActionButton(
//                         backgroundColor: whiteFFFF,
//                         onPressed: () {
//                           if (value.regionNameController.text.trim().isEmpty) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text_Widget(text: "Region name cannot be empty!",fontSize: 14,fontweight: FontWeight.w400,color: whiteFFFF,),
//                                 backgroundColor: Colors.red,
//                               ),
//                             );
//                             return;
//                           }
//                           if (value.editingRegionId?.isNotEmpty ?? false) {
//                             value.addRegionsForAdmin(
//                                 context, "EDIT", value.editingRegionId ?? "");
//                           } else {
//                             value.addRegionsForAdmin(context, "NEW", "");
//                           }
//
//                           value.clearRegionForAdmin();
//                           value.editingRegionId = "";
//                         },
//                         shape: CircleBorder(side: BorderSide(color: blue3F9D)),
//                         child: (value.editingRegionId != null &&
//                                 value.editingRegionId!.isNotEmpty)
//                             ? Text_Widget(
//                                 text: "Save",
//                                 fontSize: 14,
//                                 fontweight: FontWeight.w500,
//                                 color: violet3F9D,
//                               )
//                             : Icon(
//                                 Icons.add,
//                                 color: blue3F9D,
//                                 size: 30,
//                               ),
//                       ),
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }
class AddRegionScreen extends StatelessWidget {
  final String addedBy;

  const AddRegionScreen({super.key, required this.addedBy});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context1, provider, child) {
        return Scaffold(
          body: Container(
            color: whiteFFFF,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "Regions",
                        fontSize: 22,
                        fontweight: wt500,
                        color: black1111,
                      ),
                      Spacer(),
                      PrimaryButton_Widget(
                        text: 'Add Region',
                        fontSize: 19,
                        fontweight: wt500,
                        onPressed: () {
                          provider.clearRegionForAdmin();
                          callNext(
                            CreateRegionScreen(
                              from: 'NEW',
                              oldId: '',
                              addedBy: addedBy,
                            ),
                            context,
                          );
                        },
                        height: 50,
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: provider.regionModelList.isEmpty
                        ? (provider.isLoadingRegions?  const Center(child: SizedBox(
                      height: 24,
                        width: 24,
                        child: CircularProgressIndicator(color: blueDBF3FF,))):Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 2,
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: 'No regions found!',
                              fontSize: 16,
                              fontweight: wt500,
                              textAlign: TextAlign.center,
                              color: grey5454,
                            ),
                            sizedBoxHT5,
                          ],
                        ),
                      ),
                    ))
                        : ListView.separated(
                      itemCount: provider.regionModelList.length,
                      shrinkWrap: true,
                      itemBuilder: (context1, index) {
                        var loc = provider.regionModelList[index];
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 2,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Image.asset('assets/adminImages/region.png', scale: 4),
                                        sizedBoxWT10,
                                        Text_Widget(
                                          text: 'Region',
                                          fontSize: 16,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        sizedBoxWT10,
                                        Text_Widget(
                                          text: loc.regionName,
                                          fontSize: 16,
                                          fontweight: wt500,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      provider.isAddingRegion = false;

                                      provider.editRegionForAdmin(context,loc.regionId);
                                      callNext(
                                        CreateRegionScreen(
                                          from: "EDIT",
                                          oldId: loc.regionId,
                                          addedBy: addedBy,
                                        ),
                                        context,
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(color: Color(0xFF2C3F9D)),
                                      ),
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            "assets/editIcons.png",
                                            scale: 5,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  InkWell(
                                    onTap: () {
                                      provider.isDeletingRegion=false;
                                      showDeleteConfirmationDialog(
                                        context,
                                        loc.regionId,
                                        "deleteRegion",
                                        addedBy,
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: red04700),
                                      ),
                                      child: Icon(
                                        Icons.delete_outline_outlined,
                                        color: Colors.red,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => sizedBoxHT10,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}



// Add buildings
class CreateRegionScreen extends StatelessWidget {
  final String from, oldId, addedBy;

  CreateRegionScreen({
    super.key,
    required this.from,
    required this.oldId,
    required this.addedBy,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context1, provider, child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Center(
            child: Container(
              width: 450,
              height: 420,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Appbar_Widget(
                    title: 'Add Region',
                    fontSize: 22,
                    fontWeight: wt600,
                  ),
                  sizedBoxHT5,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: '   Region ',
                                    color: grey5454,
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            TextField(
                              controller: provider.regionNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                hintText: 'Region Name',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    children: [
                      Expanded(
                        child: provider.isAddingRegion
                            ? SizedBox(
                          height: 24,
                            width: 24,
                            child: const Center(child: CircularProgressIndicator(color: blueDBF3FF,)))
                            :  PrimaryButton_Widget(
                          text: 'Save',
                          onPressed: provider.isAddingRegion?null: () {
                            if (provider.regionNameController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text_Widget(
                                    text: "Please enter region name",
                                    fontSize: 14,
                                    color: whiteFFFF,
                                    fontweight: FontWeight.w400,
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }
                            if (provider.isRegionNameExists(provider.regionNameController.text, provider.editingRegionId)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text_Widget(
                                    text: "Region name already exists",
                                    fontSize: 14,
                                    color: whiteFFFF,
                                    fontweight: FontWeight.w400,
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }
                            if (provider.editingRegionId?.isNotEmpty ?? false) {
                              provider.addRegionsForAdmin(
                                  context, "EDIT", provider.editingRegionId ?? "");
                            } else {
                              provider.addRegionsForAdmin(context, "NEW", "");
                            }

                            provider.clearRegionForAdmin();
                            provider.editingRegionId = '';
                            provider.getRegionsForAdmin();
                            Navigator.pop(context);

                          },
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
