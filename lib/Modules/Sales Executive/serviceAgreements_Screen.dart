import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

// class ServiceAgreementsScreen extends StatelessWidget {
//   const ServiceAgreementsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: Appbar_Widget(
//         title: 'Service Agreements',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//         height: height / 12.7,
//       ),
//       body: Consumer<MainProvider>(
//         builder: (context, value, child) {
//           return Column(
//             children: [
//               Container(
//                 height: height / 16.86,
//                 width: width / 1.0,
//                 margin: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       sizedBoxWT10,
//                       BasicButton_Widget(
//                         text: 'New',
//                         text1: '1',
//                         radius: 13,
//                         backgroundColor:
//                         value.currentItem == 'New' ? blue3F9D : greyF3F3,
//                         textColor:
//                         value.currentItem == 'New' ? whiteFFFF : grey5454,
//                         width: width / 5.1,
//                         onPressed: () {
//                           value.updateString('New');
//                         },
//                       ),
//                       sizedBoxWT10,
//                       BasicButton_Widget(
//                         text: 'Extra',
//                         text1: '1',
//                         radius: 13,
//                         width: width / 4.2,
//                         backgroundColor: value.currentItem == 'Extra'
//                             ? blue3F9D
//                             : greyF3F3,
//                         textColor: value.currentItem == 'Extra'
//                             ? whiteFFFF
//                             : grey5454,
//                         onPressed: () {
//                           value.updateString('Extra');
//                         },
//                       ),
//                       sizedBoxWT10,
//                       BasicButton_Widget(
//                         text: 'Return',
//                         text1: '1',
//                         radius: 13,
//                         width: width / 4.3,
//                         backgroundColor: value.currentItem == 'Return'
//                             ? blue3F9D
//                             : greyF3F3,
//                         textColor: value.currentItem == 'Return'
//                             ? whiteFFFF
//                             : grey5454,
//                         onPressed: () {
//                           value.updateString('Return');
//                         },
//                       ),
//                       sizedBoxWT10,
//                       BasicButton_Widget(
//                         text: 'Lost',
//                         text1: '1',
//                         radius: 13,
//                         width: width / 5.1,
//                         backgroundColor: value.currentItem == 'Lost'
//                             ? blue3F9D
//                             : greyF3F3,
//                         textColor: value.currentItem == 'Lost'
//                             ? whiteFFFF
//                             : grey5454,
//                         onPressed: () {
//                           value.updateString('Lost');
//                         },
//                       ),
//                       sizedBoxWT10,
//                       BasicButton_Widget(
//                         text: 'Cancel',
//                         text1: '1',
//                         radius: 13,
//                         width: width / 4.3,
//                         backgroundColor: value.currentItem == 'Cancel'
//                             ? blue3F9D
//                             : greyF3F3,
//                         textColor: value.currentItem == 'Cancel'
//                             ? whiteFFFF
//                             : grey5454,
//                         onPressed: () {
//                           value.updateString('Cancel');
//                         },
//                       ),
//                       sizedBoxWT10,
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.only(left: 12, top: 2),
//                 height: height / 18.7,
//                 width: width / 1.1,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: whiteFFFF,
//                 ),
//                 child: const CalendarTextfield_WidgetToDate(
//                   iconColor: black0000,
//                 ),
//               ),
//               if (value.currentItem == 'Extra')
//                 Column(
//                   children: [
//                     _buildFiveGallonContainer(width, height, value.currentItem,isFirstContainer: true),
//                     _buildFiveGallonContainer(width, height, value.currentItem, isFirstContainer: false),
//                   ],
//                 )
//               else
//                 _buildFiveGallonContainer(width, height,value.currentItem),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   /// Helper function to build the row item with a divider
//   Widget _buildAlignedRow(String leftText, String rightText,{bool isRed = false}) {
//     return IntrinsicHeight(
//       child: Row(
//         children: [
//           Text_Widget(
//             text: leftText,
//             fontSize: font15,
//             fontweight: wt500,
//             color: black1111,
//           ),
//           const VerticalDivider(
//             thickness: 1,
//             color: black0000,
//           ),
//           Text_Widget(
//             text: rightText,
//             fontSize: font15,
//             fontweight: wt500,
//             color: isRed ? red3B30 :black1111,
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   Widget _buildFiveGallonContainer(double width, double height, String itemType, {bool isFirstContainer = true}) {
//
//     String subtitle = itemType == 'Return'
//         ? 'Return'
//         : itemType == 'Lost'
//         ? 'Lost'
//         : itemType == 'Cancel'
//         ? 'Cancel'
//         : itemType == 'Extra'
//         ? isFirstContainer ? 'Deposit' : 'Facility'
//         : 'Deposit';
//
//     return Container(
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       width: width / 1.1,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         color: whiteFFFF,
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text_Widget(
//                     text: 'Five Gallon Bottle',
//                     fontSize: font16,
//                     fontweight: wt500,
//                     color: blue3F9D,
//                   ),
//                   if (subtitle.isNotEmpty) ...[
//                     sizedBoxHT10,
//                     Text_Widget(
//                       text: subtitle,
//                       fontSize: font15,
//                       fontweight: wt600,
//                       color: black1111,
//                     ),
//                     sizedBoxHT5,
//                     if (itemType == 'New' ) ...[
//                       Text_Widget(
//                         text: 'Facility',
//                         fontSize: font15,
//                         fontweight: wt600,
//                         color: black1111,
//                       ),
//                     ]
//
//                   ],
//                   sizedBoxHT10,
//                   Row(
//                     children: [
//                       const Icon(
//                         Icons.person_outline,
//                         color: grey5454,
//                       ),
//                       sizedBoxWT3,
//                       Text_Widget(
//                         text: 'Rahman Ali',
//                         fontSize: font14,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               if (subtitle.isNotEmpty) ...[
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text_Widget(
//                       text: '20 AED / Bottle',
//                       fontSize: font16,
//                       fontweight: wt500,
//                       color: blue3F9D,
//                     ),
//                     sizedBoxHT10,
//                     Column(
//                       children: itemType == 'Return'
//                           ? [
//                         _buildAlignedRow('1', '0 AED'),
//                       ]
//                           : itemType == 'Lost'
//                           ? [
//                         _buildAlignedRow('1', '-20 AED', isRed: true),
//                       ]
//                           : itemType == 'Cancel'
//                           ? [
//                         _buildAlignedRow('5', '60 AED'),
//                       ]
//                           : itemType == 'Extra'
//                           ? subtitle == 'Deposit'
//                           ? [
//                         _buildAlignedRow('1', '20 AED'),
//                       ]
//                           : subtitle == 'Facility'
//                           ? [
//                         _buildAlignedRow('1', '0 AED'),
//                       ]
//                           : []
//                           : [
//                         _buildAlignedRow('3', '40 AED'),
//                         sizedBoxHT5,
//                         _buildAlignedRow('2', '0 AED'),
//                       ],
//                     ),
//
//                     itemType == 'New'
//                         ? SizedBox(height: 10)
//                         : SizedBox(height: 15),
//                     Text_Widget(
//                       text: '08/06/2024',
//                       fontSize: font13,
//                       fontweight: wt400,
//                       color: grey5454,
//                     ),
//                   ],
//                 ),
//               ],
//             ],
//           ),
//           sizedBoxHT20,
//           Container(
//             padding: const EdgeInsets.only(left: 12, top: 2),
//             height: height / 18.7,
//             width: width / 1.1,
//             decoration: BoxDecoration(
//               border: Border.all(color: grey5454, strokeAlign: 0.27),
//               borderRadius: BorderRadius.circular(14),
//               color: whiteFFFF,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Image.asset(
//                   'assets/images/pdf_Img.png',
//                   width: 14,
//                   height: 16,
//                 ),
//                 sizedBoxWT5,
//                 Text_Widget(
//                   text: 'Agreement PDF',
//                   fontSize: font14,
//                   fontweight: wt500,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//
//
// }



class ServiceAgreementsScreen extends StatelessWidget {
  const ServiceAgreementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Service Agreements',
        onBackPressed: () => Navigator.pop(context),
        height: MediaQuery.of(context).size.height / 12.7,
      ),
      body: Consumer<MainProvider>(
        builder: (context, provider, _) => Column(
          children: [
            _buildCategorySelector(context, provider),
            _buildDatePicker(context),
            _buildContentSection(context, provider),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySelector(BuildContext context, MainProvider provider) {
    final width = MediaQuery.of(context).size.width;
    final categories = ['New', 'Extra', 'Return', 'Lost', 'Cancel'];


    String getCategoryCount(String category) {
      if (category == 'Cancel') return '15';
      return '1';
    }

    return Container(
      height: MediaQuery.of(context).size.height / 16.86,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => sizedBoxWT10,
        itemBuilder: (context, index) {
          final category = categories[index];
          final count = getCategoryCount(category);

          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 10 : 0,
              right: index == categories.length - 1 ? 10 : 0,
              top: 10,
              bottom: 10,
            ),
            child: BasicButton1_Widget(
              text: category,
              text1: count,
              radius: 13,
              width: _calculateButtonWidth(context, category),
              backgroundColor: provider.currentServiceItem == category ? blue3F9D : greyF3F3,
              textColor: provider.currentServiceItem == category ? whiteFFFF : grey5454,
              onPressed: () => provider.updateServiceString(category),
            ),
          );
        },
      ),
    );
  }



  double _calculateButtonWidth(BuildContext context, String category) {
    final width = MediaQuery.of(context).size.width;
    switch (category) {
      case 'New':
      case 'Lost':
        return width / 5.1;
      case 'Extra':
        return width / 4.2;
      case 'Return':
      case 'Cancel':
        return width / 4.3;
      default:
        return width / 5.0;
    }
  }

  Widget _buildDatePicker(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      padding: const EdgeInsets.only(left: 12, top: 2),
      height: height / 18.7,
      width: width / 1.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: const LeftCalendarTextFieldWidget(
        iconColor: black0000,
      ),
    );
  }

  Widget _buildContentSection(BuildContext context, MainProvider provider) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    if (provider.currentServiceItem == 'Extra') {
      return Column(
        children: [
          _buildFiveGallonContainer(width, height, provider.currentServiceItem, isFirstContainer: true),
          _buildFiveGallonContainer(width, height, provider.currentServiceItem, isFirstContainer: false),
        ],
      );
    }
    return _buildFiveGallonContainer(width, height, provider.currentServiceItem);
  }

  Widget _buildAlignedRow(String leftText, String rightText, {bool isRed = false}) {
    return IntrinsicHeight(
      child: Row(
        children: [
          _buildRowText(leftText, black1111),
          const VerticalDivider(
            thickness: 1,
            color: black0000,
          ),
          _buildRowText(rightText, isRed ? red3B30 : black1111),
        ],
      ),
    );
  }

  Widget _buildRowText(String text, Color color) {
    return Text_Widget(
      text: text,
      fontSize: font15,
      fontweight: wt500,
      color: color,
    );
  }

  Widget _buildFiveGallonContainer(double width, double height, String itemType, {bool isFirstContainer = true}) {
    final subtitle = _getSubtitle(itemType, isFirstContainer);
    final detailRows = _getDetailRows(itemType, subtitle);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      width: width / 1.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Column(
        children: [
          _buildContainerHeader(subtitle, itemType, detailRows),
          sizedBoxHT20,
          _buildPdfButton(width, height),
        ],
      ),
    );
  }

  String _getSubtitle(String itemType, bool isFirstContainer) {
    switch (itemType) {
      case 'Return':
        return 'Return';
      case 'Lost':
        return 'Lost';
      case 'Cancel':
        return 'Cancel';
      case 'Extra':
        return isFirstContainer ? 'Deposit' : 'Facility';
      default:
        return 'Deposit';
    }
  }

  List<Widget> _getDetailRows(String itemType, String subtitle) {
    if (subtitle.isEmpty) return [];

    switch (itemType) {
      case 'Return':
        return [_buildAlignedRow('1', '0 AED')];
      case 'Lost':
        return [_buildAlignedRow('1', '-20 AED', isRed: true)];
      case 'Cancel':
        return [_buildAlignedRow('5', '60 AED')];
      case 'Extra':
        return subtitle == 'Deposit'
            ? [_buildAlignedRow('1', '20 AED')]
            : subtitle == 'Facility'
            ? [_buildAlignedRow('1', '0 AED')]
            : [];
      default:
        return [
          _buildAlignedRow('3', '40 AED'),
          sizedBoxHT5,
          _buildAlignedRow('2', '0 AED'),
        ];
    }
  }

  Widget _buildContainerHeader(String subtitle, String itemType, List<Widget> detailRows) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLeftSection(subtitle, itemType),
        if (subtitle.isNotEmpty) _buildRightSection(itemType, subtitle, detailRows),
      ],
    );
  }

  Widget _buildLeftSection(String subtitle, String itemType) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: 'Five Gallon Bottle',
          fontSize: font16,
          fontweight: wt500,
          color: blue3F9D,
        ),
        if (subtitle.isNotEmpty) ...[
          sizedBoxHT10,
          Text_Widget(
            text: subtitle,
            fontSize: font15,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT5,
          if (itemType == 'New') ...[
            Text_Widget(
              text: 'Facility',
              fontSize: font15,
              fontweight: wt600,
              color: black1111,
            ),
          ],
          sizedBoxHT10,
          _buildUserRow(),
        ],
      ],
    );
  }

  Widget _buildUserRow() {
    return Row(
      children: [
        const Icon(Icons.person_outline, color: grey5454),
        sizedBoxWT3,
        Text_Widget(
          text: 'Rahman Ali',
          fontSize: font14,
        ),
      ],
    );
  }

  Widget _buildRightSection(String itemType, String subtitle, List<Widget> detailRows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text_Widget(
          text: '20 AED / Bottle',
          fontSize: font16,
          fontweight: wt500,
          color: blue3F9D,
        ),
        sizedBoxHT10,
        Column(children: detailRows),
        itemType == 'New' ? const SizedBox(height: 10) : const SizedBox(height: 15),
        Text_Widget(
          text: '08/06/2024',
          fontSize: font13,
          fontweight: wt400,
          color: grey5454,
        ),
      ],
    );
  }

  Widget _buildPdfButton(double width, double height) {
    return Container(
      padding: const EdgeInsets.only(left: 12, top: 2),
      height: height / 18.7,
      width: width / 1.1,
      decoration: BoxDecoration(
        border: Border.all(color: grey5454, strokeAlign: 0.27),
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/pdf_Img.png',
            width: 14,
            height: 16,
          ),
          sizedBoxWT5,
          Text_Widget(
            text: 'Agreement PDF',
            fontSize: font14,
            fontweight: wt500,
          ),
        ],
      ),
    );
  }

}

class BasicButton1_Widget extends StatelessWidget {
  final String text;
  final String text1;
  final String? numberText;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  //final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;

  double? width;
  double? height;
  double? fontSize;
  double? radius;

  BasicButton1_Widget({
    super.key,
    required this.text,
    required this.text1,
    this.numberText,
    required this.onPressed,
    this.backgroundColor,
    // this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.width,
    this.height,
    this.fontSize,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<MainProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentServiceItem == text
                  ? Row(
                children: [
                  Text_Widget(
                    text: text,
                    fontSize: fontSize ?? font13,
                    fontweight: fontweight,
                    color: textColor,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(3),
                    child: CircleAvatar(
                      backgroundColor: white24,
                      radius: radius,
                      child: Text_Widget(
                        text: text1,
                        fontSize: fontSize ?? font13,
                        color: textColor,
                      ),
                    ),
                  )
                ],
              )
                  : Text_Widget(
                text: text,
                fontSize: fontSize ?? font13,
                fontweight: fontweight,
                color: textColor,
              ),
            ],
          );
        }),
      ),
    );
  }
}

