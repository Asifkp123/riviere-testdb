
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';



// class Offers_TransparentContainer extends StatelessWidget {
//   const Offers_TransparentContainer({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Consumer<CustomerCareWebMainProvider>(
//       builder: (context,value,child) {
//         return AlertDialog(
//           backgroundColor: black1111.withOpacity(.2),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(
//                         Icons.voice_chat,
//                         color: whiteFFFF,
//                       ),
//                       sizedBoxWT5,
//                       Text_Widget(
//                         text: "Offers",
//                         fontSize: font16,
//                         fontweight: wt600,
//                         color: whiteFFFF,
//                       )
//                     ],
//                   ),
//                   InkWell(
//                     onTap:(){
//                       finish(context);
//                     },
//                     child: CircleAvatar(
//                       backgroundColor: grey5454.withOpacity(.5),
//                       radius: 15,
//                       child: Icon(
//                         Icons.close,
//                         color: whiteFFFF,
//                         size: 12,
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//               sizedBoxHT20,
//               sizedBoxHT5,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   SizedBox(
//                     height: 50,
//                     child: SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Row(
//                         children: [
//
//                           InkWell(
//                             onTap: () {
//                               value.updateSelectedRegion(-1); // -1 means 'All' selected
//                             },
//                             child: Container(
//                               margin: EdgeInsets.only(right: 10),
//                               height: height / 26,
//                               width: width / 10,
//                               padding: EdgeInsets.symmetric(horizontal: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(10),
//                                 color: value.selectedRegionIndex == -1 ? blue8ED0 : whiteFFFF,
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black12,
//                                     blurRadius: 5,
//                                     spreadRadius: 2,
//                                   ),
//                                 ],
//                               ),
//                               child: Center(
//                                 child: Text_Widget(
//                                   text: "All",
//                                   fontSize: 15,
//                                   fontweight: wt400,
//                                   color: value.selectedRegionIndex == -1 ? whiteFFFF : black1111,
//                                 ),
//                               ),
//                             ),
//                           ),
//
//
//                           ...List.generate(
//                             value.regionsList.length,
//                                 (index) {
//                               final isSelected = value.selectedRegionIndex == index;
//                               return InkWell(
//                                 onTap: () {
//                                   value.updateSelectedOfferRegion(index);
//                                 },
//                                 child: Container(
//                                   margin: EdgeInsets.only(right: 10),
//                                   height: height / 26,
//                                   width: width / 10,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10),
//                                     color: isSelected ? blue8ED0 : whiteFFFF,
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black12,
//                                         blurRadius: 5,
//                                         spreadRadius: 2,
//                                       ),
//                                     ],
//                                   ),
//                                   child: Center(
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: [
//                                         Icon(
//                                           Icons.location_on_rounded,
//                                           color: isSelected ? whiteFFFF : black1111,
//                                           size: 14,
//                                         ),
//                                         sizedBoxWT5,
//                                         Text_Widget(
//                                           text: value.regionsList[index].regionName,
//                                           fontSize: 15,
//                                           fontweight: wt400,
//                                           color: isSelected ? whiteFFFF : black1111,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           )
//                         ],
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//
//               sizedBoxHT10,
//               SizedBox(
//                 height: 400,
//                 child:SingleChildScrollView(
//                   child: Column(
//                     children:
//                     List.generate(
//                       (value.filteredOffersList.length / 3).ceil(), // Number of rows
//                           (rowIndex) {
//                         return Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: List.generate(
//                             3, // 3 items per row
//                                 (colIndex) {
//                               int index = rowIndex * 3 + colIndex;
//                               if (index < value.filteredOffersList.length) {
//                                 return Container(margin: EdgeInsets.only(bottom: 10),
//                                   height:150,
//                                   width: 255, // Adjust width as needed
//
//                                   decoration: BoxDecoration(
//                                       image: DecorationImage(image: NetworkImage(value.filteredOffersList[index].offerImage),fit: BoxFit.fill),
//                                     borderRadius: BorderRadius.circular(10),
//                                     color: Colors.grey[200],
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black12,
//                                         blurRadius: 5,
//                                         spreadRadius: 2,
//                                       ),
//                                     ],
//                                   ),
//
//                                 );
//                               } else {
//                                 return SizedBox(width: 100); // Placeholder to align items
//                               }
//                             },
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 )
//
//               )
//              ],
//           ),
//         );
//       }
//     );
//   }
// }
class Offers_TransparentContainer extends StatelessWidget {
  const Offers_TransparentContainer({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, value, child) {
        return  WillPopScope(
          onWillPop: () async{
            return false;
          },
          child: AlertDialog(
            backgroundColor: black1111.withOpacity(.7),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              width: width/1.8, // Set your constant width here
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Header Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.voice_chat, color: whiteFFFF),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "Offers",
                              fontSize: font16,
                              fontweight: wt600,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () => finish(context),
                          child: CircleAvatar(
                            backgroundColor: grey5454.withOpacity(.5),
                            radius: 15,
                            child: Icon(Icons.close, color: whiteFFFF, size: 12),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT20,

                    /// Region Filter Scroll
                    SizedBox(
                      height: 50,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal, // Enable horizontal scrolling
                        child: Row(
                          children: [
                            /// All button
                            InkWell(
                              onTap: () {
                                value.updateSelectedRegion(-1);
                              },
                              child: Container(
                                margin: EdgeInsets.only(right: 10),
                                height: height / 26,
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: value.selectedRegionIndex == -1 ? blue8ED0 : whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 5,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text_Widget(
                                    text: "All",
                                    fontSize: 15,
                                    fontweight: wt400,
                                    color: value.selectedRegionIndex == -1 ? whiteFFFF : black1111,
                                  ),
                                ),
                              ),
                            ),

                            /// Dynamic regions
                            ...List.generate(
                              value.regionsList.length,
                                  (index) {
                                final isSelected = value.selectedRegionIndex == index;
                                return InkWell(
                                  onTap: () {
                                    value.updateSelectedOfferRegion(index);
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(right: 10),
                                    height: height / 26,
                                    padding: EdgeInsets.symmetric(horizontal: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: isSelected ? blue8ED0 : whiteFFFF,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black12,
                                          blurRadius: 5,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.location_on_rounded,
                                            color: isSelected ? whiteFFFF : black1111,
                                            size: 14,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: value.regionsList[index].regionName,
                                            fontSize: 15,
                                            fontweight: wt400,
                                            color: isSelected ? whiteFFFF : black1111,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),


                    sizedBoxHT10,

                    /// Offers Grid Section
                    SizedBox(
                      height: 400,
                      child: SingleChildScrollView(
                        child: Column(
                          children: List.generate(
                            (value.filteredOffersList.length / 3).ceil(),
                                (rowIndex) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  3,
                                      (colIndex) {
                                    int index = rowIndex * 3 + colIndex;
                                    if (index < value.filteredOffersList.length) {
                                      return Container(
                                        margin: EdgeInsets.only(bottom: 10),
                                        height: 150,
                                        // width: 255,
                                        width: width/5.9,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image:NetworkImage("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${value.filteredOffersList[index].offerImage}"),
                                            // image: NetworkImage(value.filteredOffersList[index].offerImage),
                                            fit: BoxFit.fill,
                                            onError: (exception, stackTrace) {},
                                          ),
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
                                      return SizedBox(width: 255);
                                    }
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
