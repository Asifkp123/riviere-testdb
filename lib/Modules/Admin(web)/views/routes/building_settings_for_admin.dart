import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../../SalesManager/views/SalesManScreen/Widgets/buildSettingsCard.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class BuildingSettingsForAdmin extends StatelessWidget {
  const BuildingSettingsForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(
            children: [
              sizedBoxHT20,
              _buildHeader(context, width),
              sizedBoxHT20,
              _buildSettingsContainer(width, context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double width) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        InkWell(
          onTap: () => provider.backToRoutScreen(),
          child: Icon(Icons.arrow_back_ios_new, size: width / 53.33),
        ),
        sizedBoxWT5,
        Text_Widget(
          text: 'Building Settings',
          fontSize: width / 71.11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }

  Widget _buildSettingsContainer(double width, BuildContext context) {
    final val = Provider.of<AdminProvider>(context);

    List<CustomerModel> sectionAList =
        val.buildingSettingsListAdmin.where((customer) {
      return val.buildingToSectionMap[customer.buildingNumber] == 'Section A';
    }).toList();
    print(sectionAList.length.toString() + "section a");
    List<CustomerModel> sectionBList =
        val.buildingSettingsListAdmin.where((customer) {
      return val.buildingToSectionMap[customer.buildingNumber] == 'Section B';
    }).toList();
    print(sectionBList.length.toString() + "section b");
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
        border: Border.all(color: whiteEBEB),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLegendRow(),
          sizedBoxHT20,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Section A Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: sectionAList.map((customer) {
                    final number = int.tryParse(customer.buildingNumber) ?? 0;
                    final name =(customer.buildingName) ?? '';
                    final id = customer.buildingId;
                    // print("dsjhbfhbsdfhgh");
                    // print(name);
                    // print(id);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Dismissible(
                        key: Key("buildingA_$name"),
                        direction: DismissDirection.horizontal,
                        confirmDismiss: (direction) async {
                          String targetSection =
                              direction == DismissDirection.endToStart
                                  ? "Section A"
                                  : "Section B";
                          if (targetSection != 'Section A') {
                            bool? confirm = await showDialog<bool>(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Confirm Section Change'),
                                content: Text(
                                    'Move Building $name to $targetSection?'),
                                actions: [
                                  TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: const Text('Cancel')),
                                  TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child:  Text('Confirm',style: TextStyle(color: Colors.green),)),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              print(id);
                              print("cxcvjnjnjc");
                              val.addPendingChange(
                                  id, targetSection,customer.routeNumber,customer.regionId);

                              // await val.updateBuildingSection(customer.buildingId, customer.routeNumber, targetSection);
                              val.setSection(
                                  customer.buildingNumber, targetSection);
                            }
                          }
                          return false;
                        },
                        background: Container(
                          alignment: Alignment.centerLeft,
                          color: Colors.grey.withOpacity(0.3),
                          padding: const EdgeInsets.only(left: 20),
                          child: const Icon(Icons.arrow_forward,
                              color: orange770A),
                        ),
                        secondaryBackground: Container(
                          alignment: Alignment.centerRight,
                          color: Colors.grey.withOpacity(0.3),
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.arrow_back, color: blue3F9D),
                        ),
                        child: BuildSettingsCardAdmin(
                          itemColor: blue3F9D,
                          number: number,
                          buildingName: customer.buildingName ?? '',
                          bottleCount: customer.dsrBottles,
                          cardWidth: width / 2.3,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              sizedBoxWT10,

              /// Section B Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: sectionBList.map((customer) {
                    final number = int.tryParse(customer.buildingNumber) ?? 0;
                    final name =(customer.buildingName) ?? '';

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Dismissible(
                        key: Key("buildingB_$name"),
                        direction: DismissDirection.horizontal,
                        confirmDismiss: (direction) async {
                          String targetSection =
                              direction == DismissDirection.endToStart
                                  ? "Section A"
                                  : "Section B";
                          if (targetSection != 'Section B') {
                            bool? confirm = await showDialog<bool>(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Confirm Section Change'),
                                content: Text(
                                    'Move Building $name to $targetSection?'),
                                actions: [
                                  TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: const Text('Cancel')),
                                  TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child:  Text('Confirm',style: TextStyle(color: Colors.green),)),

                                ],
                              ),
                            );
                            if (confirm == true) {
                              val.addPendingChange(
                                  customer.buildingId, targetSection,customer.routeNumber,customer.regionId);

                              val.setSection(
                                  customer.buildingNumber, targetSection);
                            }
                          }
                          return false;
                        },
                        background: Container(
                          alignment: Alignment.centerLeft,
                          color: Colors.grey.withOpacity(0.3),
                          padding: const EdgeInsets.only(left: 20),
                          child: const Icon(Icons.arrow_forward,
                              color: orange770A),
                        ),
                        secondaryBackground: Container(
                          alignment: Alignment.centerRight,
                          color: Colors.grey.withOpacity(0.3),
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.arrow_back, color: blue3F9D),
                        ),
                        child: BuildSettingsCardAdmin(
                          itemColor: orange770A,
                          number: number,
                          buildingName: customer.buildingName ?? '',
                          bottleCount: customer.dsrBottles,
                          cardWidth: width / 2.3,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          sizedBoxHT20,
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildLegendRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLegendItem("Salesman - A", blue56CF),
        _buildLegendItem("Salesman - B", orange770A),
      ],
    );
  }

  Widget _buildLegendItem(String text, Color color) {
    return Row(
      children: [
        Container(
            color: color,
            padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 1.5)),
        sizedBoxWT3,
        CircleAvatar(backgroundColor: color, radius: 2),
        sizedBoxWT3,
        Text_Widget(
            text: text, fontSize: font12, fontweight: wt600, color: color),
      ],
    );
  }

  Widget _buildCardColumn(double width, Color color, List<int> numbers) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: numbers
          .map((number) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: BuildSettingsCard(
                    itemColor: color,
                    number: number,
                    cardWidth: width / 3.87,
                  ),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildAlignedCardColumn(double width, Color color, List<int> numbers,
      {bool isEnd = false}) {
    return Row(
      mainAxisAlignment:
          isEnd ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Column(
          children: numbers
              .map((number) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: BuildSettingsCard(
                      itemColor: color,
                      number: number,
                      cardWidth: width / 3.87,
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildCardRow(
      double width, Color color, List<CustomerModel> customerList) {
    return Row(
      children: customerList
          .map(
            (customer) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: BuildSettingsCardAdmin(
                itemColor: color,
                number: int.tryParse(customer.buildingNumber) ?? 0,
                // fallback if not parsable
                cardWidth: width / 3.87,
                buildingName: customer.buildingName ?? '',
                bottleCount: customer.dsrBottles,
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final val = Provider.of<AdminProvider>(context, listen: false);
    return Row(
      children: [
        Expanded(
            child: SecondaryButton_Widget(
          text: 'Cancel',
          onPressed: () {
            provider.backToRoutScreen();
          },
          backgroundColor: whiteF4F4,
        )),
        sizedBoxWT20,
        Expanded(
          child: PrimaryButton_Widget(
            text: 'Submit',
            onPressed: () async {
              final pendingChangesCopy =
              Map<String, Map<String, String>>.from(val.pendingChanges);

              for (final entry in pendingChangesCopy.entries) {
                final buildingId = entry.key;
                final section = entry.value['section'] ?? '';
                final route = entry.value['route'] ?? '';
                final region = entry.value['region'] ?? '';

                val.updateBuildingSection(buildingId, route, region, section);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Moved Successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              }

              // val.clearPendingChanges();
              provider.backToRoutScreen();
            },
          ),
        )
      ],
    );
  }
}
