import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/addOfferScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/myColors.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';

class OfferDetails extends StatelessWidget {
  final String offerId;
  final String offerImage;
  final String offerRegion;
  const OfferDetails({super.key,required  this.offerId,required this.offerImage,required this.offerRegion});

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
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          back(context);
                        },
                          child: Icon(Icons.arrow_back)),
                      Text_Widget(text: "Offers Details", fontSize: 22,fontweight: FontWeight.w500, color: black1111,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              provider.editOffers(context, offerId);
                              callNext(AddOfferScreen(from: 'EDIT', oldId: offerId,), context);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors
                                    .white, // Fill color white
                                borderRadius:
                                BorderRadius.circular(30),
                                border: Border.all(
                                    color: Color(0xFF2C3F9D)),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/editIcons.png",
                                    scale: 5,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT15,
                          InkWell(
                            onTap: () {
                              showDeleteConfirmationDialog(context,offerId,"deleteOffer",'');
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.circular(20),
                                border: Border.all(
                                    color: red04700),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons
                                        .delete_outline_outlined,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                    ],
                  ),
                  sizedBoxHT25,
              Container(
                width: 543,
                height: 60,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  color: Color(0xFFEBEBEB),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(text:
                      "Region",fontSize: 12, fontweight: FontWeight.w400,color: grey5454,
                    ),
                    Text_Widget(text:
                    "$offerRegion",fontSize: 14, fontweight: FontWeight.w400,color: grey5454,
                    ),
                  ],
                ),),
                  sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 250,
                width: 543,
                decoration: BoxDecoration(
                  color: Color(0xFFF4F4F4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child:ClipRRect(
                    borderRadius: BorderRadius.circular(34),
                    child: offerImage.isNotEmpty
                        ? Image.network(
                      offerImage.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                      width: 495,
                      height: 200,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        print("Image load error: $error");
                        return Container(
                          width: 495,
                          height: 200,
                          color: Color(0xffEDF3FF),
                          alignment: Alignment.center,
                          child: Icon(Icons.broken_image, color: Colors.grey, size: 50),
                        );
                      },
                    )
                        : Container(
                      width: 495,
                      height: 200,
                      color: Color(0xffEDF3FF),
                      alignment: Alignment.center,
                      child: Icon(Icons.image_not_supported, color: Colors.grey, size: 50),
                    ),
                  )

                ),
              )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
