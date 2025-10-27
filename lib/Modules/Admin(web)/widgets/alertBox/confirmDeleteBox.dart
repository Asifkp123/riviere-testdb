import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

void showDeleteConfirmationDialog(
    BuildContext context, String id, String from,String addedBy) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        title: const Text_Widget(text: "Are you sure you want to delete?",fontSize: 20,color: black1111, fontweight: FontWeight.w500,),
        actions: [
          SecondaryButton_Widget(
            text: "Cancel",
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
          ),
          from == "deleteRegion"? Consumer<AdminProvider>(builder: (context1, value, child) {
            return value.isDeletingRegion
                ? const SizedBox(
              height: 24,
                width: 24,
                child:  CircularProgressIndicator(
                  color: blue3F9D,
                ))
                : PrimaryButton_Widget(
              text: "Submit",
              onPressed: value.isDeletingRegion?null: () {
                  value.deleteRegionForAdmin(context, id);

                  },
            );
          }):   from == "deleteLocation"? Consumer<AdminProvider>(builder: (context1, value, child) {
            return value.isLoadingDeleteLocation
                ? SizedBox(
                              height: 24,
                width: 24,
                child:  CircularProgressIndicator(
                  color: blue3F9D,
                ))
                : PrimaryButton_Widget(
              text: "Submit",
              onPressed: value.isLoadingDeleteLocation?null: () {
                  value.deleteLocationsForAdmin(context, id,addedBy);

                  },
            );
          }):
          Consumer<AdminProvider>(builder: (context2, value, child) {
            return PrimaryButton_Widget(
              text: "Submit",
              onPressed: () {
                if (from == "deleteCustomer") {
                  value.deleteCustomerType(context, id);
                  back(context);
                } else if (from == "deleteSupplier") {
                  value.deleteSupplierForAdmin(context, id);
                  back(context);
                } else if (from == "deleteComplaint") {
                  value.deleteComplaintCategory(context, id,addedBy);
                  back(context);
                }
                else if (from == "deleteZone") {
                  value.deleteZoneForAdmin(context, id,addedBy);
                  back(context);
                }
                else if(from=="deleteOffer"){
                  value.deleteOffer(context, id);
                  back(context);
                  back(context);
                }
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text_Widget( text: "Deleted Successfully",fontSize: 12,fontweight: FontWeight.w500,color: whiteFFFF,),
                  backgroundColor: Colors.red,
                ));
              },
            );
          })
        ],
      );
    },
  );
}

// delete with out Functions..........
void showDeleteConfirmationDialoggg(
  BuildContext context, {
  required String sub,
  required String cancelText,
  required String okText,
  required VoidCallback onOkPressed,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        title: Text(sub), // Custom Message
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SecondaryButton_Widget(
                text: cancelText,
                onPressed: () {
                  back(context);
                },
              ),
              sizedBoxWT10,
              // OK Button with Custom Action
              PrimaryButton_Widget(
                text: okText,
                onPressed: () {
                  onOkPressed();
                  Navigator.pop(context);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Deleted Successfully"),
                      backgroundColor: Colors.red,
                    ),
                  );

                },
              ),
            ],
          ),
        ],
      );
    },
  );
}

void showDeleteConfirmationDialogForBuilding(
  BuildContext context, {
  required String sub,
  required String cancelText,
  required String okText,
  required VoidCallback onOkPressed,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return Consumer<AdminProvider>(
        builder: (context,adPro,_) {
          return AlertDialog(
            backgroundColor: whiteFFFF,
            title: Text(sub), // Custom Message
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SecondaryButton_Widget(
                    text: cancelText,
                    onPressed: () {
                      back(context);
                    },
                  ),
                  sizedBoxWT10,
                  // OK Button with Custom Action
                  PrimaryButton_Widget(
                    text: okText,
                    child: adPro.deleteBuildingsLoader?
                    const SizedBox(
                      width: 25,
                      height: 25,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor:
                        AlwaysStoppedAnimation<Color>(
                            Colors.white),
                      ),
                    ):null,
                    onPressed: () {
                      onOkPressed();

                    },
                  ),
                ],
              ),
            ],
          );
        }
      );
    },
  );
}


void showRemoveProductImageDialog(
  BuildContext context, {
  required String sub,
  required String cancelText,
  required String okText,
  required VoidCallback onOkPressed,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        title: Text(sub), // Custom Message
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SecondaryButton_Widget(
                text: cancelText,
                onPressed: () {
                  back(context);
                },
              ),
              sizedBoxWT10,
              // OK Button with Custom Action
              PrimaryButton_Widget(
                text: okText,
                onPressed: () {
                  onOkPressed();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Image remove successfully"),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      );
    },
  );
}
