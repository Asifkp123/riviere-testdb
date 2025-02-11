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
                    value.deleteRegionForAdmin(context,id);
                    back(context);
                  }
                  else if(from=="deleteCustomer"){
                    value.deleteCustomerType(context,id);
                    back(context);
                  }
                  else if(from=="deleteSupplier"){
                    value.deleteSupplierForAdmin(context,id);
                    back(context);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Deleted successfully"),backgroundColor: Colors.red,));
                },
                );

              } )
        ],
      );
    },
  );
}



