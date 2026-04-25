import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';

class AddBannerScreen extends StatelessWidget {
  const AddBannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Form(
        key: _formKey,
        child: Center(
          child: Container(
            width: 450,
            height: 500,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),

            child: Consumer<AdminProvider>(
              builder: (context1, addValue, _) {
                return  Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: (){
                              back(context);
                            },
                              child: Icon(Icons.arrow_back_ios,color: cl000000,size: 30,)),
                          Text("Add Banner",style: GoogleFonts.poppins(
                            fontSize: 20,fontWeight: FontWeight.w500,color: cl000000
                          ),),
                          SizedBox()
                        ],
                      ),
                      SizedBox(height: 30,),
                      Container(
                        height: 250,
                        width: 250,
                        decoration: BoxDecoration(
                          color: whiteF4F4,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: addValue.selectedProductImage == null
                            ? Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 20),
                            Text("Upload Image",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w700,
                                )),
                            SizedBox(height: 5),
                            Text("Image should be JPEG or PNG",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                )),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 23),
                              child: DottedBorder(
                                color: Color(0xff5B5EFC),
                                strokeWidth: 2,
                                dashPattern: [15, 10],
                                borderType: BorderType.RRect,
                                child: Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(vertical: 34),
                                  alignment: Alignment.center,
                                  child: PrimaryButton_Widget(
                                    text: "Browse file",
                                    backgroundColor: blue8ED0,
                                    borderColor: Color(0xff5B5EFC),
                                    onPressed: () async {
                                      await addValue.pickProductImage(context);
                                    },
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                          ],
                        )
                            : GestureDetector(
                          onTap: () {
                            showRemoveProductImageDialog(
                              context,
                              sub: "Remove Image?",
                              cancelText: "No",
                              okText: "Yes",
                              onOkPressed: () {
                                addValue.removeProductImage();
                                back(context);
                              },
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              addValue.selectedProductImage!,
                              height: 250,
                              width: 250,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 50,),
                      Row(
                        children: [
                          Expanded(
                              child:  SecondaryButton_Widget(
                                  text: 'Cancel', onPressed: () {
                                back(context);
                              })),
                          sizedBoxWT15,

                          Consumer<AdminProvider>(
                            builder: (context,adPro,_) {
                              return Expanded(
                                child: PrimaryButton_Widget(
                                    text: 'Add',
                                    child: adPro.addBannerLoader
                                        ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    )
                                        : null,
                                    onPressed: adPro.addBannerLoader
                                        ? null
                                        : () async {
                                      if (_formKey.currentState!.validate()) {
                                        if (adPro.selectedProductImage == null) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                              content: Text('Please upload image first'),
                                              backgroundColor: Colors.red,
                                              behavior: SnackBarBehavior.floating,
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                          return;
                                        }

                                        try {
                                          if(adPro.addBannerLoader){
                                            return;
                                          }

                                          await adPro.addBanners(context);

                                          if (context.mounted) {
                                            _formKey.currentState!.reset();
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text('Banner added successfully!'),
                                                backgroundColor: Colors.green,
                                                behavior: SnackBarBehavior.floating,
                                                duration: Duration(seconds: 2),
                                              ),
                                            );

                                            // Navigate after showing success message
                                            Future.delayed(const Duration(seconds: 1), () {
                                              if (context.mounted) {
                                                back(context);
                                              }
                                            });
                                          }
                                        } catch (e) {
                                          print("Error in onPressed: $e");

                                          // Handle error in UI
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text('Failed to add Banner: ${e.toString()}'),
                                                backgroundColor: Colors.red,
                                                behavior: SnackBarBehavior.floating,
                                                duration: const Duration(seconds: 3),
                                              ),
                                            );
                                          }
                                        }
                                      }
                                    }

                                ),
                              );
                            }
                          ),

                        ],

                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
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
