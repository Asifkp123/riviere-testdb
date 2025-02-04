import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

void showDeleteConfirmationDialog(BuildContext context, String id,String  from) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Are you sure you want to delete?"),
        content: Text("This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: Text("Cancel"),
          ),
          Consumer<AdminController>(
              builder: (context,value,child) {
                return ElevatedButton(
                  onPressed: () {
                    if(from=="deleteRegion"){
                      value.deleteRegionForAdmin(id );
                    }
                    // else if(from=="deleteProduct"){
                    //   value.deleteProduct(id, context);
                    // }

                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: Text("Delete"),
                );
              }
          ),
        ],
      );
    },
  );
}