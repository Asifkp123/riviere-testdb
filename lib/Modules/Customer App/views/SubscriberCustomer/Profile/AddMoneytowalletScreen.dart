import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../PaymentPage/PaymentPageSubApp.dart';
class AddMoneytowalletScreen extends StatelessWidget {
  const AddMoneytowalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Add Money to Wallet',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  sizedBoxHT80,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(child: Text_Widget(text: "AED", fontSize: font32,fontweight: wt700,color: Colors.grey.shade300,)),
                      Center(child: Text_Widget(text: "Enter Amount Here", fontSize: font14,fontweight: wt500,color: black1111,)),
                    ],
                  ),
                  sizedBoxHT80,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: "Why you use wallet", fontSize: font16,fontweight: FontWeight.w500,color: black1111,),
                      sizedBoxHT15,
                      Text_Widget(
                        text: "Adding money to your Riviere wallet offers numerous advantages that enhance your shopping experience. Here's why you should consider keeping a balance in your wallet. "
                            "By keeping a balance in your Riviere wallet, you unlock a world of convenience, security, and exclusive benefits that make your shopping experience more enjoyable and efficient.",
                        fontSize: font12,
                        fontweight: FontWeight.w400,
                        color: black1111,
                      ) ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 190),
                    child: Container(
                        width: width/1,
                        height: height/18,
                        child: PrimaryButton_Widget(text: "Payment", onPressed: (){
                          callNext(PaymentPageSubApp(), context);
                        },)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

    );
  }
}
