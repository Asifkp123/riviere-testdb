import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/searchSelectField.dart';

import '../../../Constants/fontWeights.dart';
import 'cashier_homescreen.dart';
import 'cashier_settlementreport.dart';
import 'credit_settlement_screen.dart';

class CashierRoutesearchscreen extends StatelessWidget {
  const CashierRoutesearchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteFFFF,
        actions: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Muhammed Naushad Para...",
                    style: GoogleFonts.poppins(
                      color: blue2C3F,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    "+971 2-8765432",
                    style: GoogleFonts.poppins(
                      color: blue2C3F,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                width: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8, right: 5),
                child: Image.asset(
                  "assets/web/icons/prof.png",
                  scale: 5,
                ),
              )
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Container(
                height: 50,
                width: width,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                    ),
                    image: DecorationImage(
                        image: AssetImage("assets/web/images/bluebg.png"),
                        fit: BoxFit.cover)),
                child: Center(
                  child: Text(
                    "Like water, great support should be clear, essential, and reach everyone who needs it.",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: height / 15,
              ),
              SizedBox(
                width: width / 4.2,
                height: height / 4,
                child: Image.asset(
                  "assets/images/imagesplash.png",
                  scale: 6,
                ),
              ),
              SizedBox(
                height: height / 18,
              ),
              SearchSelectWidget(regionId: '', userId: '',),
              const SizedBox(
                height: 15,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      callNext(CashierSettlementReport(), context);
                    },
                    child: Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            image: const DecorationImage(
                                image: AssetImage("assets/web/images/settlebg.png"),
                                fit: BoxFit.cover)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.list_alt,
                              color: whiteFFFF,
                              size: 20,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              "Settlement Report",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: whiteFFFF,
                              ),
                            ),
                          ],
                        )),
                  ),
                  const SizedBox(
                    width: 50,
                  ),
                  InkWell(
                    onTap: () {
                      callNext(CreditSettlementScreen(fromWhere: '',), context);
                    },
                    child: Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            image: const DecorationImage(
                                image: AssetImage("assets/web/images/settlebg.png"),
                                fit: BoxFit.cover)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.credit_card,
                              color: whiteFFFF,
                              size: 20,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              "Credit Settlement",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: whiteFFFF,
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomAutocompleteweb extends StatelessWidget {
  final String labelText;
  final List<String> options;
  final void Function(String) onSelected;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;
  final double borderRadius;
  final double? height;

  const CustomAutocompleteweb({
    super.key,
    required this.labelText,
    required this.options,
    required this.onSelected,
    this.titleStyle,
    this.optionStyle,
    this.borderRadius = 18,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          height: 85,
          width: 600,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: blue2C3F.withOpacity(0.5),
              ),
            ),
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF000000)
                    .withOpacity(0.1), // `--sds-color-black-100`
                offset: const Offset(
                    0, 10), // `--sds-size-depth-0`, `--sds-size-depth-100`
                blurRadius: 10, // `--sds-size-depth-100`
                spreadRadius: -2.5, // `--sds-size-depth-negative-025`
              ),
            ],
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              return options
                  .where((String option) => option
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (
              BuildContext context,
              TextEditingController fieldTextEditingController,
              FocusNode fieldFocusNode,
              VoidCallback onFieldSubmitted,
            ) {
              return Row(
                children: [
                  Expanded(
                    child: TextField(
                      textAlign: TextAlign.left,
                      focusNode: fieldFocusNode,
                      controller: fieldTextEditingController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        labelText: labelText,
                        labelStyle: const TextStyle(
                          color: Color(0xFF545454),
                          fontSize: 12,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                        ),
                        // suffixIcon:
                      ),
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: black1111,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      fieldFocusNode.requestFocus();
                      callNext(CashierHomeScreen(docId: '', fromWhere: '', regionId: '', routeNumber: '',staffName: '',routeList: '',
                        searchedModel: null!, queryId: '', cashierId: '', staffJobRole: '',
                      ), context);
                    },
                    child: Container(
                        height: 40,
                        width: 116,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: blue2C3F,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Search",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: whiteFFFF,
                              ),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            const Icon(
                              Icons.search_rounded,
                              color: whiteFFFF,
                              size: 15,
                            )
                          ],
                        )),
                  ),
                ],
              );
            },
            onSelected: onSelected,
            optionsViewBuilder: (
              BuildContext context,
              AutocompleteOnSelected<String> onSelected,
              Iterable<String> options,
            ) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2,
                    height: 200,
                    color: Colors.white,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: MediaQuery.of(context).size.width / 1.5,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(option,
                                        style: optionStyle ??
                                            TextStyle(
                                              fontWeight: wt500,
                                              color: const Color(0xFF545454),
                                            )),
                                    const SizedBox(height: 10),
                                  ],
                                ),
                                InkWell(
                                    onTap: () {
                                      callNext(CashierHomeScreen(docId: '', fromWhere: '', regionId: '', routeNumber: '',staffName: '',routeList: '',
                                      searchedModel: null!, queryId: '', cashierId: '', staffJobRole: '',), context);
                                    },
                                    child: const Icon(
                                      Icons.keyboard_arrow_right,
                                      color: black1111,
                                    ))
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
