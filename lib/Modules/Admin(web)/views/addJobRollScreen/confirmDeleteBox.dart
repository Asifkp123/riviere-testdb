import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/databaseFuctionsController.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

void showDeleteConfirmationDialogforJobRoll(
    BuildContext context, String id, String from) {
  final value2 = Provider.of<AdminProvider>(context);
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        title: Text("Are you sure you want to delete?"),
        actions: [
          SecondaryButton_Widget(
            text: "Cancel",
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
          ),
          Consumer<DatabaseFunctionProvider>(builder: (context, value, child) {
            return PrimaryButton_Widget(
              text: "Submit",
              onPressed: () {
                if (from == "deleteRegion")
                  // value.deleteJobRollForAdmin(context, id);
                back(context);

                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text("Deleted successfully"),
                  backgroundColor: Colors.grey,
                ));
              },
            );
          })
        ],
      );
    },
  );
}
