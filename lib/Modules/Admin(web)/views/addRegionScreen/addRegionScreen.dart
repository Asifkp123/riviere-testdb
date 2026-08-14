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
                      if (provider.canAdd('region'))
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
                        ),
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
                                        Image.asset('assets/web/adminImages/region.png', scale: 4),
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
                                  if (provider.canEdit('region'))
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
                                  if (provider.canEdit('region') && provider.canDelete('region'))
                                    SizedBox(width: 10),
                                  if (provider.canDelete('region'))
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
