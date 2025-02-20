import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// class AddOfferScreen extends StatelessWidget {
//   const AddOfferScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Center(
//         child: Consumer<AdminProvider>(
//           builder: (context,value,child) {
//             return Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(15),
//                 color: whiteFFFF,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.1), // Shadow color
//                     spreadRadius: 2, // Spread radius
//                     blurRadius: 5, // Blur radius
//                     offset: Offset(0, 1), // Changes the position of the shadow
//                   ),
//                 ],
//               ),
//               width: 580,
//               padding: EdgeInsets.all(16),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Appbar_Widget(
//                     title: 'Add Offer',
//                     fontSize: 16,
//                     fontWeight: wt600,
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             width: 543, // Ensure the width is bounded
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Container(
//                                       width: 543, // Ensure bounded width
//                                       child: Container(
//                                         padding:
//                                             EdgeInsets.symmetric(horizontal: 10),
//                                         decoration: BoxDecoration(
//                                           color: greyEBEB,
//                                           borderRadius: BorderRadius.circular(10),
//                                         ),
//                                         height: 50,
//                                         child: DropdownButtonHideUnderline(
//                                           child: DropdownButton<String>(
//                                             value: value
//                                                     .selectedOfferRegion
//                                                     .isNotEmpty
//                                                 ? value
//                                                     .selectedOfferRegion
//                                                 : null,
//                                             hint: Text("Select Region"),
//                                             items: value
//                                                 .regionModelList
//                                                 .map((region) {
//                                               return DropdownMenuItem<String>(
//                                                 value: region.regionName,
//                                                 child: Text(
//                                                   region.regionName,
//                                                   style: TextStyle(
//                                                       fontSize: 16,
//                                                       color: Colors.black),
//                                                 ),
//                                               );
//                                             }).toList(),
//                                             onChanged: (newValue) {
//                                               value
//                                                   .updateOfferRegion(newValue!);
//                                             },
//                                             icon: Icon(
//                                               Icons
//                                                   .keyboard_arrow_down_outlined,
//                                               color: Colors.black,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           sizedBoxHT10,
//                           Container(
//                             padding: EdgeInsets.symmetric(horizontal: 10),
//                             height: 250,
//                             width: 543,
//                             decoration: BoxDecoration(
//                                 color: whiteF4F4,
//                                 borderRadius: BorderRadius.circular(12)),
//                             child: Column(
//                               children: [
//                                 sizedBoxHT10,
//                                 Text_Widget(
//                                   text: "Upload Image",
//                                   fontSize: 16,
//                                   color: black0000,
//                                   fontweight: FontWeight.w700,
//                                 ),
//                                 sizedBoxHT10,
//                                 DottedBorder(
//                                   color: Color(0xff5B5EFC), // Border color
//                                   strokeWidth: 2, // Border thickness
//                                   dashPattern: [
//                                     15,
//                                     10
//                                   ], // Dotted pattern: [dot size, space size]
//                                   borderType:
//                                       BorderType.RRect, // Use rounded rectangle
//                                   radius: Radius.circular(34), // Corner radius
//                                   child: Container(
//                                     width: 495,
//                                     height: 167,
//                                     decoration: BoxDecoration(
//                                         color: Color(0xffEDF3FF),
//                                         borderRadius: BorderRadius.circular(34)),
//                                     alignment: Alignment.center,
//                                     child: PrimaryButton_Widget(
//                                       text: "Browse file",
//                                       backgroundColor: blue8ED0,
//                                       borderColor: Color(0xff5B5EFC),
//                                       onPressed: () {
//                                             value.imageFromGalleryOffer(context);
//                                       },
//                                     ),
//                                   ),
//                                 ),
//                                 // Image.asset(
//                                 //   'assets/adminImages/offercard1.png',
//                                 //   scale: 2,
//                                 // ),
//                               ],
//                             ),
//                           ),
//                           Row(
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   sizedBoxHT10,
//                                   Text_Widget(
//                                     text: '  • Dimensions: 600px × 1200px ',
//                                     fontSize: 12,
//                                     fontweight: wt400,
//                                     color: grey5454,
//                                   ),
//                                   Text_Widget(
//                                     text: '  • Maximum File Size: 2 MB',
//                                     fontSize: 12,
//                                     fontweight: wt400,
//                                     color: grey5454,
//                                   )
//                                 ],
//                               ),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   sizedBoxHT10,
//                                   Text_Widget(
//                                     text: '  • Minimum Size: 400px × 800px ',
//                                     fontSize: 12,
//                                     fontweight: wt400,
//                                     color: grey5454,
//                                   ),
//                                   Text_Widget(
//                                     text: '  • Format: JPG, PNG',
//                                     fontSize: 12,
//                                     fontweight: wt400,
//                                     color: grey5454,
//                                   )
//                                 ],
//                               )
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT20,
//
//
//                         Row(
//                         children: [
//                           Expanded(
//                               child:
//                                   PrimaryButton_Widget(text: 'Save', onPressed: () {
//                                     value.addOffer();
//                                     back(context);
//                                   }))
//                         ],
//
//
//                   )
//                 ],
//               ),
//             );
//           }
//         ),
//       ),
//     );
//   }
// }

class AddOfferScreen extends StatelessWidget {
  const AddOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Consumer<AdminProvider>(
          builder: (context, provider, child) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              width: 580,
              padding: EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Appbar_Widget(
                    title: 'Add Offers',
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                  _buildMainContent(context, provider),
                  SizedBox(height: 20),
                  _buildSaveButton(context, provider),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, AdminProvider provider) {
    return Column(
      children: [
        _buildRegionDropdown(provider),
        SizedBox(height: 10),
        _buildImageUploader(context, provider),
        _buildImageSpecs(),
      ],
    );
  }

  Widget _buildRegionDropdown(AdminProvider provider) {
    return Container(
      width: 543,
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Color(0xFFEBEBEB),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: provider.selectedOfferRegion.isNotEmpty
              ? provider.selectedOfferRegion
              : null,
          hint: Text("Select Region"),
          items: provider.regionModelList.map((region) {
            return DropdownMenuItem<String>(
              value: region.regionName,
              child: Text(
                region.regionName,
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            if (newValue != null) {
              provider.updateOfferRegion(newValue);
            }
          },
          icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
        ),
      ),
    );
  }

  Widget _buildImageUploader(BuildContext context, AdminProvider provider) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 250,
      width: 543,
      decoration: BoxDecoration(
        color: Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          SizedBox(height: 10),
          // Only show the "Upload Image" text when no image is selected
          if (provider.offerImage == null)
            Text(
              "Upload Image",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
          SizedBox(height: 10),
          if (provider.offerImage != null)
          // Show selected image
            Container(
              width: 495,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(34),
                color: Color(0xffEDF3FF),
                // color:Colors.yellow,
                image: DecorationImage(
                  image: MemoryImage(provider.offerImage!),
                  fit: BoxFit.cover,
                ),
              ),
            )
          else
          // Show dotted border with browse button when no image
            DottedBorder(
              color: Color(0xff5B5EFC),
              strokeWidth: 2,
              dashPattern: [15, 10],
              borderType: BorderType.RRect,
              radius: Radius.circular(34),
              child: Container(
                width: 495,
                height: 167,
                decoration: BoxDecoration(
                  color: Color(0xffEDF3FF),
                  borderRadius: BorderRadius.circular(34),
                ),
                alignment: Alignment.center,
                child: PrimaryButton_Widget(
                  text: "Browse file",
                  backgroundColor: blue8ED0,
                  borderColor: Color(0xff5B5EFC),
                  onPressed: () async {
                    try {
                      await provider.imageFromGalleryOffer(context);
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to select image: $e')),
                      );
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
  Widget _buildImageSpecs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text(
                '  • Dimensions: 600px × 1200px ',
                style: TextStyle(fontSize: 12, color: Color(0xFF545454)),
              ),
              Text(
                '  • Maximum File Size: 2 MB',
                style: TextStyle(fontSize: 12, color: Color(0xFF545454)),
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text(
                '  • Minimum Size: 400px × 800px ',
                style: TextStyle(fontSize: 12, color: Color(0xFF545454)),
              ),
              Text(
                '  • Format: JPG, PNG',
                style: TextStyle(fontSize: 12, color: Color(0xFF545454)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton(BuildContext context, AdminProvider provider) {
    return SizedBox(
      width: double.infinity,
      child: PrimaryButton_Widget(
        text: provider.isLoadingOffer ? 'Saving...' : 'Save',
        width: double.infinity,
        height: 50,
        fontSize: 16,
        // backgroundColor: provider.isLoadingOffer ? blue5BCC : blue3F9D,
        backgroundColor:blue3F9D,

        onPressed: provider.isLoadingOffer
            ? () {} // Empty callback when loading
            : () async {
          try {
            await provider.addOffer();
            Navigator.pop(context);
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to save offer: $e')),
            );
          }
        },
      ),
    );
  }
}
