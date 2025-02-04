import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

void showDeleteConfirmationDialog(BuildContext context, String id,String  from) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        title: Text("Are you sure you want to delete?"),

        actions: [
          SecondaryButton_Widget(text: "Cancel", onPressed: () {
        Navigator.of(context).pop(); // Close the dialog
      }, ),

          Consumer<AdminController>(
              builder: (context,value,child) {
                return PrimaryButton_Widget(text: "Submit", onPressed: () {
                  if (from == "deleteRegion") {
                    value.deleteRegionForAdmin(id);
                    back(context);
                  }
                },
                );
                //   ElevatedButton(
                //   onPressed: () {
                //     if(from=="deleteRegion"){
                //       value.deleteRegionForAdmin(id );
                //     }
                //     // else if(from=="deleteProduct"){
                //     //   value.deleteProduct(id, context);
                //     // }
                //
                //     Navigator.of(context).pop(); // Close the dialog
                //   },
                //   child: Text("Delete"),
                // );
                // }
              } )
        ],
      );
    },
  );
}