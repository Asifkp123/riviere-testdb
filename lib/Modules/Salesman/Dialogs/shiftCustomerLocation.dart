import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/widgets/TextFiledForRigionDropDown.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/customizedFormField2.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../General Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import '../controllers/salesManProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';

void showShiftLocationForSMDialog(
    BuildContext context, CustomerDetailsModel customer) {
  final provider = Provider.of<SalesManProvider>(context, listen: false);

  // Initialize focus nodes for the dialog
  final regionFocus = FocusNode();
  final locationNameFocus = FocusNode();
  final streetNameFocus = FocusNode();
  final roadNameFocus = FocusNode();
  final buildingNameFocus = FocusNode();
  final routeFocus = FocusNode();
  final buildingNumberFocus = FocusNode();
  final floorFocus = FocusNode();
  final roomNumberFocus = FocusNode();
  final remarksFocus = FocusNode();

  // Don't forget to dispose focus nodes when dialog is closed
  Future.delayed(Duration.zero, () {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PopScope(
          onPopInvoked: (_) {
            // Dispose focus nodes when dialog is closed
            regionFocus.dispose();
            locationNameFocus.dispose();
            streetNameFocus.dispose();
            roadNameFocus.dispose();
            buildingNameFocus.dispose();
            routeFocus.dispose();
            buildingNumberFocus.dispose();
            floorFocus.dispose();
            roomNumberFocus.dispose();
            remarksFocus.dispose();
          },
          child: Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: 15),
            backgroundColor: whiteF7F7,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              decoration: BoxDecoration(
                color: whiteF7F7,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text_Widget(
                      text: 'Shift Location',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                    sizedBoxHT10,
                    // TextFormField_Widget_for_RegionDropDown(
                    //   focusNode: regionFocus,
                    //   onFieldSubmitted: (_) => locationNameFocus.requestFocus(),
                    //   dropdownItems: [
                    //     "Dubai",
                    //     "Abu Dhabi",
                    //     "Al Ain",
                    //     "Sharjah",
                    //     "Ajman"
                    //   ],
                    //   title: "Region ",
                    //   titleColor: grey5454,
                    //   onChanged: (value) =>
                    //       provider.setSelectedRegion(value ?? ''),
                    //   value: provider.selectedRegion,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter your Street name';
                    //     }
                    //     return null;
                    //   },
                    //   borderColor: Colors.transparent,
                    // ),
                    // TextFormField_Widget(
                    //   focusNode: locationNameFocus,
                    //   onFieldSubmitted: (_) => streetNameFocus.requestFocus(),
                    //   controller: provider.locationNameController,
                    //   title: "Location Name",
                    //   titleColor: grey5454,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter your Main Road name';
                    //     }
                    //     return null;
                    //   },
                    // ),
                    // TextFormField_Widget(
                    //   focusNode: streetNameFocus,
                    //   onFieldSubmitted: (_) => roadNameFocus.requestFocus(),
                    //   title: "Street Name",
                    //   titleColor: grey5454,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter your Landmark';
                    //     }
                    //     return null;
                    //   },
                    // ),
                    // TextFormField_Widget(
                    //   focusNode: roadNameFocus,
                    //   onFieldSubmitted: (_) => buildingNameFocus.requestFocus(),
                    //   title: "Road Name",
                    //   titleColor: grey5454,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter your Landmark';
                    //     }
                    //     return null;
                    //   },
                    // ),
                    // TextFormField_Widget(
                    //   focusNode: buildingNameFocus,
                    //   onFieldSubmitted: (_) => routeFocus.requestFocus(),
                    //   title: "Building Name",
                    //   titleColor: grey5454,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter your Landmark';
                    //     }
                    //     return null;
                    //   },
                    // ),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //   children: [
                    //     TextFormField2_Widget(
                    //       focusNode: routeFocus,
                    //       onFieldSubmitted: (_) =>
                    //           buildingNumberFocus.requestFocus(),
                    //       title: "Route",
                    //       titleColor: grey5454,
                    //       length: MediaQuery.of(context).size.width / 3,
                    //       validator: (value) {
                    //         if (value == null || value.isEmpty) {
                    //           return 'Please enter your Region';
                    //         }
                    //         return null;
                    //       },
                    //     ),
                    //     sizedBoxWT5,
                    //     Expanded(
                    //       child: TextFormField2_Widget(
                    //         focusNode: buildingNumberFocus,
                    //         onFieldSubmitted: (_) => floorFocus.requestFocus(),
                    //         title: "Building Number",
                    //         titleColor: grey5454,
                    //         validator: (value) {
                    //           if (value == null || value.isEmpty) {
                    //             return 'Please enter your Route';
                    //           }
                    //           return null;
                    //         },
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //   children: [
                    //     Expanded(
                    //       child: TextFormField2_Widget(
                    //         focusNode: floorFocus,
                    //         onFieldSubmitted: (_) =>
                    //             roomNumberFocus.requestFocus(),
                    //         title: "Floor",
                    //         titleColor: grey5454,
                    //         validator: (value) {
                    //           if (value == null || value.isEmpty) {
                    //             return 'Please enter Delivery Day';
                    //           }
                    //           return null;
                    //         },
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //     Expanded(
                    //       child: TextFormField2_Widget(
                    //         focusNode: roomNumberFocus,
                    //         onFieldSubmitted: (_) =>
                    //             remarksFocus.requestFocus(),
                    //         title: "Building Name",
                    //         titleColor: grey5454,
                    //         validator: (value) {
                    //           if (value == null || value.isEmpty) {
                    //             return 'Please enter Building Number';
                    //           }
                    //           return null;
                    //         },
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // TextFormField_Widget(
                    //   focusNode: remarksFocus,
                    //   title: "Remarks",
                    //   titleColor: grey5454,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter Remarks';
                    //     }
                    //     return null;
                    //   },
                    // ),
                    // sizedBoxHT10,
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //   children: [
                    //     Expanded(
                    //       child: SecondaryButton_Widget(
                    //         text: 'Cancel',
                    //         onPressed: () {
                    //           provider.clearShiftLocationControllers();
                    //           Navigator.pop(context);
                    //         },
                    //         width: MediaQuery.of(context).size.width / 3.1,
                    //       ),
                    //     ),
                    //     SizedBox(
                    //       width: 10,
                    //     ),
                    //     Expanded(
                    //       child: PrimaryButton_Widget(
                    //         text: 'Submit',
                    //         onPressed: () async {
                    //           final success = await provider
                    //               .submitShiftLocationRequest(customer);
                    //           if (success) {
                    //             Navigator.pop(context);
                    //             ScaffoldMessenger.of(context).showSnackBar(
                    //               SnackBar(
                    //                   content: Text(
                    //                       'Shift location request submitted successfully')),
                    //             );
                    //           } else {
                    //             ScaffoldMessenger.of(context).showSnackBar(
                    //               SnackBar(
                    //                   content: Text(
                    //                       'Failed to submit shift location request')),
                    //             );
                    //           }
                    //         },
                    //         width: MediaQuery.of(context).size.width / 3.1,
                    //       ),
                    //     )
//                      ],
  //                  )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  });
}
