
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


///
class Offers_TransparentContainer extends StatelessWidget {
  const Offers_TransparentContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // list of images
    List<String> imgList = [
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",
      "assets/adminImages/offercard1.png",

    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context,value,child) {
        return AlertDialog(
          backgroundColor: black1111.withOpacity(.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.voice_chat,
                        color: whiteFFFF,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Offers",
                        fontSize: font16,
                        fontweight: wt600,
                        color: whiteFFFF,
                      )
                    ],
                  ),
                  InkWell(
                    onTap:(){
                      finish(context);
                    },
                    child: CircleAvatar(
                      backgroundColor: grey5454.withOpacity(.5),
                      radius: 15,
                      child: Icon(
                        Icons.close,
                        color: whiteFFFF,
                        size: 12,
                      ),
                    ),
                  )
                ],
              ),
              sizedBoxHT20,
              sizedBoxHT5,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: width / 10,
                    height: height / 26,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      color: blue8ED0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: whiteFFFF,
                          size: 14,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Dubai",
                          fontSize: font10,
                          fontweight: wt400,
                          color: whiteFFFF,
                        )
                      ],
                    ),
                  ),
                  sizedBoxWT5,
                  Container(
                    width: width / 10,
                    height: height / 26,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: grey5454,
                          size: 14,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Abu Dhabi",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        )
                      ],
                    ),
                  ),
                  sizedBoxWT5,
                  Container(
                    width: width / 10,
                    height: height / 26,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: grey5454,
                          size: 14,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Al Ain",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        )
                      ],
                    ),
                  ),
                  sizedBoxWT5,
                  Container(
                    width: width / 10,
                    height: height / 26,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: grey5454,
                          size: 14,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Sharjah",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        )
                      ],
                    ),
                  ),
                  sizedBoxWT5,
                  Container(
                    width: width / 10,
                    height: height / 26,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: grey5454,
                          size: 14,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Ajman",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        )
                      ],
                    ),
                  )
                ],
              ),
              sizedBoxHT10,
              SizedBox(
                height: 400,
                child:SingleChildScrollView(
                  child: Column(
                    children: List.generate(
                      (value.offerslList.length / 3).ceil(), // Number of rows
                          (rowIndex) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                            3, // 3 items per row
                                (colIndex) {
                              int index = rowIndex * 3 + colIndex;
                              if (index < value.offerslList.length) {
                                return Container(margin: EdgeInsets.only(bottom: 10),
                                  height:150,
                                  width: 255, // Adjust width as needed

                                  decoration: BoxDecoration(
                                      image: DecorationImage(image: NetworkImage(value.offerslList[index].offerImage),fit: BoxFit.fill),
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.grey[200],
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 5,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),

                                );
                              } else {
                                return SizedBox(width: 100); // Placeholder to align items
                              }
                            },
                          ),
                        );
                      },
                    ),
                  ),
                )

              )





            ],
          ),
        );
      }
    );
  }
}