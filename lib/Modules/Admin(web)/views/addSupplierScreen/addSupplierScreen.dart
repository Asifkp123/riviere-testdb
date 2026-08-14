import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class addSupplierScreen extends StatelessWidget {
  const addSupplierScreen({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Consumer<AdminProvider>(
              builder: (context,value,child) {
                return Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 8),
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
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Current Suppliers",
                              fontSize: 22,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
        
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Wrap(
                              spacing: 16, // Space between containers horizontally
                              runSpacing: 16, // Space between rows
                              children: value.supplierModelList.map((suppiler) {
                                bool isSelected=value.selectedSupplierId==suppiler.supplierId;
                                return GestureDetector(
                                  onTap: () {
                                    value.toggleSupplierSelection(suppiler.supplierId);
                                  },
                                  child: Container(
                                    // width: 250,
                                    width: (suppiler.SupplierName.length * 10).clamp(250, constraints.maxWidth * 0.8).toDouble(),
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min, // Wrap content
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            suppiler.SupplierName,style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
        
                                              fontFamily: GoogleFonts.poppins().fontFamily
                                          ),
        
                                            overflow: TextOverflow.ellipsis,
                                            softWrap: true,
        
                                          ),
                                        ),
                                        if(isSelected)
                                          Row(
                                            children: [
                                              if (value.canEdit('current_supplier')) ...[
                                                sizedBoxWT5,
                                                Opacity(
                                                  opacity: isSelected?1:0,
                                                  child: Container(
                                                    height: 35,
                                                    width: 35,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(color: black1111),
                                                    ),
                                                    child: IconButton(
                                                      style: IconButton.styleFrom(
                                                        backgroundColor: whiteFFFF,
                                                      ),
                                                      onPressed: () {
                                                        value.editSupplierForAdmin(context,suppiler.supplierId);
                                                      },
                                                      icon: Image.asset("assets/web/icons/editbutton.png", scale: 4),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                              if (value.canDelete('current_supplier')) ...[
                                                sizedBoxWT5,
                                                Opacity(
                                                  opacity: isSelected?1:0,
                                                  child: Container(
                                                    height: 35,
                                                    width: 35,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(color: black1111),
                                                    ),
                                                    child: IconButton(
                                                      style: IconButton.styleFrom(
                                                        backgroundColor: whiteFFFF,
                                                      ),
                                                      onPressed: () {
                                                        showDeleteConfirmationDialog( context, suppiler.supplierId,"deleteSupplier",'');
                                                        // value.deleteRegionForAdmin(region.id);
                                                      },
                                                      icon: Image.asset("assets/web/icons/deletebutton.png", scale: 4),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ),
                      Builder(builder: (context) {
                        bool isEditing = value.editingSupplierId != null && value.editingSupplierId!.isNotEmpty;
                        bool canPerform = isEditing ? value.canEdit('current_supplier') : value.canAdd('current_supplier');
                        if (!canPerform) return const SizedBox.shrink();
                        return Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              width: 300,
                              child: TextField(
                                controller: value.supplierNameController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyF4F5,
                                  border: OutlineInputBorder(borderSide: BorderSide.none),
                                  hintText: 'Enter New Suppiler',
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 50,
                              child: FloatingActionButton(
                                backgroundColor: whiteFFFF,
                                onPressed: () {
                                  if (value.supplierNameController.text.trim().isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text_Widget(text: "Supplier name cannot be empty!",fontSize: 14,color: whiteFFFF,fontweight: FontWeight.w400,),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                    return;
                                  }
                                  if(value.editingSupplierId?.isNotEmpty??false){
                                    value.addSuppliersForAdmin(context,"EDIT", value.editingSupplierId??"");
                                  }
                                  else{
                                    value.addSuppliersForAdmin(context,"NEW","" );
                                  }
        
                                  value.clearSupplierForAdmin();
                                  value.editingSupplierId="";
                                },
                                shape: CircleBorder(side: BorderSide(color: blue3F9D)),
                                child: (value.editingSupplierId!=null&&value.editingSupplierId!.isNotEmpty)?
                                Text_Widget(text: "Save",fontSize: 14,fontweight: FontWeight.w500, color: violet3F9D,):
                                Icon(
                                  Icons.add,
                                  color: blue3F9D,
                                  size: 30,
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                );
              }
          ),
        ),
      ),
    );
  }
}


































