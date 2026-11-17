import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/addOfferScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/offerDetails.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';


class OffersScreen extends StatelessWidget {
  OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
              children: [
                Text_Widget(
                  text: "Offers",
                  fontSize: 22,
                  fontweight: wt500,
                  color: black1111,
                ),
                Spacer(),
                Consumer<AdminProvider>(
                  builder: (context,val,child) {
                    return PrimaryButton_Widget(
                      text: 'Add Offer',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        callNext(AddOfferScreen(from: 'NEW', oldId: '',), context);
                        val.clearOffer();
                      },
                      height: 50,
                    );
                  }
                )
              ],
            ),
          ),
          sizedBoxHT15,
          Consumer<AdminProvider>(
            builder: (context,value,child) {
              if (value.offerModelList.isEmpty) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    sizedBoxHT20,
                    Text_Widget(
                      text: 'No Offer Added!',
                      fontSize: 16,
                      fontweight: wt500,
                      textAlign:  TextAlign.center,
                      color: grey5454,
                    ),
                  ],
                );
              }
              return GridView.builder(
                shrinkWrap: true,
                itemCount:value.offerModelList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisExtent: 150,
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16),
                itemBuilder: (context, index) {
                  var offer=value.offerModelList[index];
                  return InkWell(
                    onTap: () {
                      callNext(OfferDetails(offerImage: offer.offerImage, offerRegion: offer.regionName, offerId: offer.offerId,), context);
                    },
                    child:
                    // ClipRRect(
                    //   borderRadius: BorderRadius.circular(15),
                    //   child: Image.network(
                    //     offer.offerImage,
                    //     fit: BoxFit.fill,
                    //     width: double.infinity,
                    //     height: double.infinity,
                    //     errorBuilder: (context, error, stackTrace) {
                    //       return Container(
                    //         color: Colors.grey.shade200,
                    //         alignment: Alignment.center,
                    //         child: Icon(Icons.broken_image, color: Colors.grey, size: 40),
                    //       );
                    //     },
                    //     loadingBuilder: (context, child, loadingProgress) {
                    //       if (loadingProgress == null) return child;
                    //       return Center(child: CircularProgressIndicator());
                    //     },
                    //   ),
                    // )
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: offer.offerImage.isNotEmpty
                          ? Image.network(
                        offer.offerImage.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) {
                          print("Image load error: $error");
                          return Container(
                            color: Colors.grey[300],
                            alignment: Alignment.center,
                            child: Icon(Icons.broken_image, color: Colors.grey, size: 50),
                          );
                        },
                      )
                          : Container(
                        color: Colors.grey[200],
                        alignment: Alignment.center,
                        child: Icon(Icons.image_not_supported, color: Colors.grey, size: 50),
                      ),
                    )

                  );
                }
              );
            }
          )
        ],
      ),
    );
  }
}
// Container(
//   width: 200,
//   decoration: BoxDecoration(
//     borderRadius: const BorderRadius.all(
//       Radius.circular(30.0),
//     ),
//     // color: whiteFFFF,
//     boxShadow: [
//       BoxShadow(
//         color: Colors.grey.withOpacity(0.5),
//         spreadRadius: 1,
//         blurRadius: 2,
//         offset:
//             const Offset(0, 1), // changes position of shadow
//       ),
//     ],
//   ),
//   child: const TextField(
//     decoration: InputDecoration(
//       fillColor: whiteFFFF,
//       filled: true,
//       hintText: 'Search Here...',
//       prefixIcon: Padding(
//         padding: EdgeInsets.only(left: 10.0),
//         child: Icon(Icons.search),
//       ),
//       border: OutlineInputBorder(
//         borderSide: BorderSide(color: grey5454),
//         borderRadius: BorderRadius.all(
//           Radius.circular(30.0),
//         ),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderSide: BorderSide(color: grey5454),
//         borderRadius: BorderRadius.all(
//           Radius.circular(30.0),
//         ),
//       ),
//       disabledBorder: OutlineInputBorder(
//         borderSide: BorderSide(color: grey5454),
//         borderRadius: BorderRadius.all(
//           Radius.circular(30.0),
//         ),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.all(Radius.circular(30.0)),
//       ),
//     ),
//   ),
// ),
// sizedBoxWT15,
