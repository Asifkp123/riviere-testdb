import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/add_composition.dart'
    hide UpdateBuildings;

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../General Manager(Web)/Views/addBuildingScreen/addBuildingScreen.dart';
import '../controllers/admin_controllers.dart';
import '../widgets/alertBox/confirmDeleteBox.dart';
import '../widgets/custom_dropdown_widget.dart';
import 'addBuildingScreen/addBuildingScreen.dart' hide CreateBuildingScreen;

class CompositionPage extends StatelessWidget {
  const CompositionPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  offset: const Offset(0, 4), // changes position of shadow
                ),
              ],
            ),
            child: Row(
              children: [
                Text_Widget(
                  text: "Compositions",
                  fontSize: 22,
                  fontweight: wt500,
                ),
                const Spacer(),
                Consumer<AdminProvider>(builder: (context1, value1, child) {
                  return PrimaryButton_Widget(
                    text: 'Add Composition',
                    fontSize: 19,
                    fontweight: wt500,
                    onPressed: () {
                      callNext(
                          AddComposition(
                            from: '',
                            regionId: '',
                            regionName: '',
                            routeName: '',
                          ),
                          context);
                      // value1.clearBuildingValues();
                      // value1.clearBuildingScreen();
                    },
                    width: 260,
                    height: 50,
                  );
                })
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                dataRowMinHeight: 50,
                dataRowMaxHeight: double.infinity,
                headingRowColor: WidgetStateProperty.all(blueF3FF),
                border: TableBorder.all(color: Colors.white, width: 1.5),
                columns: const [
                  DataColumn(
                      label: Text(
                    'SL',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  )),
                  DataColumn(
                      label: Text(
                    'Composition',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  )),
                  DataColumn(
                      label: Text(
                    '(Approx.) in mg/L',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  )),
                  DataColumn(
                    label: Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'التركيب',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: black1111,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  DataColumn(
                      label: Text(
                    'Edit',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  )),
                  DataColumn(
                      label: Text(
                    'Delete',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  )),
                ],
                rows: List.generate(10, (index) {
                  // final model = agreementProvider.filterServiceAgreementReportList[index];

                  return DataRow(
                    color: WidgetStateProperty.all(
                        index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
                    cells: [
                      DataCell(Text('${index + 1}')),
                      DataCell(Text(
                        "Chlorine gsdegseg efgegerg esgewgregerg gftee ",
                        style: const TextStyle(
                            color: Color(0xFF545454),
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      )),
                      DataCell(Text(
                        "1-5",
                        style: const TextStyle(
                            color: Color(0xFF545454),
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      )),
                      DataCell(
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "clorine",
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        InkWell(
                          onTap: () async {
                            // final building = value1
                            //     .filteredBuildingDetailsList[
                            // index];
                            //
                            // value1.updateBuildingRegion(
                            //     building
                            //         .buldingRegion);
                            //
                            // value1
                            //     .updateBuildingRoute(
                            //     building.route);
                            //
                            // await value1
                            //     .loadLocationsForRoute(
                            //     building.route);
                            //
                            // value1
                            //     .updateBuildingLocation(
                            //     building
                            //         .location);
                            //
                            // value1.buildingNameController
                            //     .text =
                            //     building
                            //         .buildingName;
                            // value1.buildingNumberController
                            //     .text =
                            //     building
                            //         .buildingNumber;
                            // value1.buildingLatitudeController
                            //     .text =
                            //     building
                            //         .buildingLatitude
                            //         .toString();
                            // value1.buildingLongitudeController
                            //     .text =
                            //     building
                            //         .buildingLongitude
                            //         .toString();
                            // value1.buildingStreetNameController
                            //     .text =
                            //     building
                            //         .buildingStreetName;

                            // callNext(
                            //     UpdateBuildings(
                            //       buildingId: building
                            //           .buildingId,
                            //       buildingRegion:
                            //       building
                            //           .buldingRegion,
                            //     ),
                            //     context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              // Fill color white
                              borderRadius: BorderRadius.circular(30),
                              border:
                                  Border.all(color: const Color(0xFF2C3F9D)),
                            ),
                            child: Image.asset(
                              "assets/editIcons.png",
                              scale: 5,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        InkWell(
                          onTap: () {
                            showDeleteConfirmationDialogForBuilding(
                              context,
                              sub:
                                  "Are you sure you want to delete the composition?",
                              cancelText: "Cancel",
                              okText: "Delete",
                              onOkPressed: () {
                                // if(value1.deleteBuildingsLoader){
                                //   return;
                                // }
                                // final building =
                                // value1.filteredBuildingDetailsList[
                                // index];
                                // value1.deletedBuildings(
                                //     building
                                //         .buildingId,
                                //     context);
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: red04700),
                            ),
                            child: const Icon(
                              Icons.delete_outline_outlined,
                              color: Colors.red,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
