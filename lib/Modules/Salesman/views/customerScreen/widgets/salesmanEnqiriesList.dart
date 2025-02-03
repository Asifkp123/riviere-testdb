import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../widgets/CustomerDetailCardForEnquiries.dart';

class Salesmanenqirieslist extends StatelessWidget {
  Salesmanenqirieslist({super.key});
  final List<String> customerType = [
    'Residence Customer',
    'Corparate Customer',
    'Watchman',
    'Shop',
  ];
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Building Icon and Text
            SizedBox(
              child: Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    size: 12,
                    color: black0000,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: 'Building',
                    fontSize: font12,
                    color: grey8181,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 7,
            ),

            SizedBox(
              child: Row(
                children: [
                  const Image(
                    image: AssetImage('assets/icons/stackIcon.png'),
                    width: 12,
                    color: black0000,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: 'floor',
                    fontSize: font12,
                    color: grey8181,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 7,
            ),
            SizedBox(
              child: Row(
                children: [
                  const Icon(
                    Icons.circle,
                    size: 12,
                    color: greenCF08,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: 'New',
                    fontSize: font12,
                    color: grey8181,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 7,
            ),
            SizedBox(
                child: Row(
              children: [
                const Icon(
                  Icons.remove_circle,
                  size: 12,
                  color: red30000,
                ),
                sizedBoxWT3,
                Text_Widget(
                  text: 'DND',
                  fontSize: font12,
                  color: grey8181,
                ),
              ],
            )),
          ],
        ),
        sizedBoxHT10,
        ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CustomerDetailsScreenForSalesmanForEnqiries(
                            showEditButton: true,

                                // CustomerDetailsScreenForSalesman /// previous page

                          ),
                        ),

                    );
                  },
                  child: Salesmanorderscard(
                      showRedGreenIcon: false,
                      customerType: customerType[index]),
                ),
            separatorBuilder: (context, index) => SizedBox(
                  height: 14,
                ),
            itemCount: customerType.length),
      ],
    );
  }
}
