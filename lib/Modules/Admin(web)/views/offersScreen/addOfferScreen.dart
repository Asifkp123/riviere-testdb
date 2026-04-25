import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/offersScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class AddOfferScreen extends StatelessWidget {
  String from;
  String oldId;
   AddOfferScreen({super.key,required this.from,required this.oldId});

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
                    title:from=="EDIT"?"Edit Offer" :'Add Offers',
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
        SizedBox(height: 20),
        _buildImageUploader(context, provider),
        _buildImageSpecs(),
      ],
    );
  }

  Widget _buildRegionDropdown(AdminProvider provider) {
    return Container(
      height: 70,
      width: 543,
      decoration: BoxDecoration(
        color: Color(0xFFEBEBEB),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text_Widget(text: "  Region", fontSize: 12,color: grey5454,fontweight: FontWeight.w400,),
          ),
          Container(
            width: 543,
            height: 30,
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
                hint: Text_Widget(text: "Select Region",fontSize: 14,),
                items: provider.regionModelList.map((region) {
                  return DropdownMenuItem<String>(
                    value: region.regionName,
                    child: Text_Widget(text:
                      region.regionName,fontSize: 16, color:black1B1F,fontweight: FontWeight.w400,),

                  );
                }).toList(),
                onChanged: (newValue) {
                  if (newValue != null) {
                    provider.updateOfferRegion(newValue);
                  }
                },
                icon: Icon(Icons.keyboard_arrow_down_outlined, color:black1111),
              ),
            ),
          ),
        ],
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
          Text_Widget(text:
            "Upload Image",
              fontSize: 16,
              color:black0000,
              fontweight: FontWeight.w700,
          ),
          SizedBox(height: 10),

          if (provider.offerImage != null)
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 495,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(34),
                    color: Color(0xffEDF3FF),
                    image: DecorationImage(
                      image: MemoryImage(provider.offerImage!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 70,
                  child: PrimaryButton_Widget(
                    text: "Browse File",
                    backgroundColor: blue8ED0,
                    borderColor: Color(0xff5B5EFC),
                    onPressed: () async {
                      try {
                        await provider.imageFromGalleryOffer(context);
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text_Widget( text: 'Failed to select image: $e',fontSize: 14,)),
                        );
                      }
                    },
                  ),
                ),
              ],
            )
          else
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
                  text: "Browse File",
                  backgroundColor: blue8ED0,
                  borderColor: Color(0xff5B5EFC),
                  onPressed: () async {
                    try {
                      await provider.imageFromGalleryOffer(context);
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text_Widget( text: 'Failed to select image: $e',fontSize: 14,)),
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
              sizedBoxHT10,
              Text_Widget(text:
                '  • Dimensions: 600px × 1200px ',fontSize: 12, color: grey5454,fontweight: FontWeight.w400,),

              Text_Widget(text:
                '  • Maximum File Size: 2 MB',fontSize: 12, color: grey5454,fontweight: FontWeight.w400,),

            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text_Widget(text:
                '  • Minimum Size: 400px × 800px ',fontSize: 12, color:grey5454,fontweight: FontWeight.w400,),

              Text_Widget(text:
                '  • Format: JPG, PNG',fontSize: 12, color: grey5454,fontweight: FontWeight.w400,),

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
        text: provider.isLoadingOffer ? 'Saving...' :(from=="EDIT"?"Update": 'Save'),
        width: double.infinity,
        height: 50,
        fontSize: 16,
        backgroundColor:blue3F9D,

        onPressed: provider.isLoadingOffer
            ? () {} // Empty callback when loading
            : () async {
          try {
            if(from=="NEW"){
              await provider.addOffer(context,from,"");


            }
            else{
              await provider.addOffer(context,from, oldId);
              back(context);
            }

          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text_Widget( text: 'Failed to select image: $e',fontSize: 14,)),
            );
          }
        },
      ),
    );
  }

}
// Widget _buildImageUploader(BuildContext context, AdminProvider provider) {
//   // Find the current offer being edited if in edit mode
//   OfferModel? currentOffer;
//   if (from == "EDIT") {
//     try {
//       currentOffer = provider.offerModelList.firstWhere(
//             (offer) => offer.offerId == oldId,
//       );
//     } catch (e) {
//       // No matching offer found
//     }
//   }
//
//   final bool hasNetworkImage = from == "EDIT" &&
//       currentOffer != null &&
//       provider.offerImage == null &&
//       currentOffer.offerImage.isNotEmpty;
//
//   return Container(
//     padding: EdgeInsets.symmetric(horizontal: 10),
//     height: 250,
//     width: 543,
//     decoration: BoxDecoration(
//       color: Color(0xFFF4F4F4),
//       borderRadius: BorderRadius.circular(12),
//     ),
//     child: Column(
//       children: [
//         SizedBox(height: 10),
//         // Only show the "Upload Image" text when no image is selected
//         if (provider.offerImage == null && !hasNetworkImage)
//           Text(
//             "Upload Image",
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.black,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//         SizedBox(height: 10),
//         if (provider.offerImage != null)
//         // Show selected image from memory
//           Container(
//             width: 495,
//             height: 200,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(34),
//               color: Color(0xffEDF3FF),
//               image: DecorationImage(
//                 image: MemoryImage(provider.offerImage!),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           )
//         else if (hasNetworkImage)
//         // Show network image for edit mode
//           Container(
//             width: 495,
//             height: 200,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(34),
//               color: Color(0xffEDF3FF),
//               image: DecorationImage(
//                 image: NetworkImage(currentOffer!.offerImage),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           )
//         else
//         // Show dotted border with browse button when no image
//           DottedBorder(
//             color: Color(0xff5B5EFC),
//             strokeWidth: 2,
//             dashPattern: [15, 10],
//             borderType: BorderType.RRect,
//             radius: Radius.circular(34),
//             child: Container(
//               width: 495,
//               height: 167,
//               decoration: BoxDecoration(
//                 color: Color(0xffEDF3FF),
//                 borderRadius: BorderRadius.circular(34),
//               ),
//               alignment: Alignment.center,
//               child: PrimaryButton_Widget(
//                 text: "Browse file",
//                 backgroundColor: blue8ED0,
//                 borderColor: Color(0xff5B5EFC),
//                 onPressed: () async {
//                   try {
//                     await provider.imageFromGalleryOffer(context);
//                   } catch (e) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text('Failed to select image: $e')),
//                     );
//                   }
//                 },
//               ),
//             ),
//           ),
//       ],
//     ),
//   );
// }
