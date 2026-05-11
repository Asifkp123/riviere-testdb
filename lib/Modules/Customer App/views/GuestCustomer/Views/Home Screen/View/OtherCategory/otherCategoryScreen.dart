import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/OtherCategory/widget/otherCategoryGridView_Widget.dart';

import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';


class OtherCategoryScreen extends StatelessWidget {
  const OtherCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: Colors.white,
        body:
        SafeArea(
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
                  'Other Category',
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: wt500,
                    fontSize: 18,
                  ),
                ),
                backgroundColor: Colors.grey.withOpacity(0.10),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    color: whiteFFFF,
                    child:
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                      child: Column(
                        children: [
                          OtherCategoryViewWidget(context),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )

    );
  }
}
