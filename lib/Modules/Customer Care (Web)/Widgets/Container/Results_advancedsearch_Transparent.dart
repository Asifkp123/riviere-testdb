import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/resultContainer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/customer.dart';

// Updated Results_advancedsearch_transparent widget to accept and display dynamic results
class Results_advancedsearch_transparent extends StatelessWidget {
  final List<Customer> results;

  const Results_advancedsearch_transparent({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
              Text_Widget(
                text: "Search Result",
                fontSize: font14,
                fontweight: wt600,
                color: whiteFFFF,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context); // Close the dialog
                },
                child: const CircleAvatar(
                  backgroundColor: grey5454,
                  radius: 12,
                  child: Icon(
                    Icons.close,
                    color: whiteFFFF,
                    size: 12,
                  ),
                ),
              ),
            ],
          ),
          sizedBoxHT15,
          SizedBox(
            height: MediaQuery.of(context).size.height / 2 + 20, // Adjust height to fit the card
           width: MediaQuery.of(context).size.width ,
            child: results.isNotEmpty
                ? ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 1,
              itemBuilder: (context, index) {
                final customer = results[index];
                return resultContainerWidget(customer: customer);
              },
              separatorBuilder: (context, index) => sizedBoxWT20,
            )

                : Center(
              child: Text_Widget(
                text: "No data found",
                fontSize: font14,
                fontweight: wt400,
                color: black1111,
              ),
            ),
          ),        ],
      ),
    );
  }
}
