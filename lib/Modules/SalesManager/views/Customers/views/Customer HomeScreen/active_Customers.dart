import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/active_CustomerDeatails.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../Widgets/customerCardWidget.dart';

Widget activeCustomers(BuildContext context) {
  final provider = Provider.of<SalesManagerMainProvider>(context);

  return Column(
    children: [
      InkWell(
        onTap: () {
          callNext(ActiveCustomerDetails(), context);
        },
        child: provider.customersListSalesManager.isNotEmpty? ListView.builder(
          shrinkWrap: true,
          itemCount: provider.customersListSalesManager.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final customer = provider.customersListSalesManager[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: EnqueryDetailCardSalesManager(
                      showRedGreenIcon: false,
                      items: customer,
                    ),
                  )
              ),
            );
          },
        ):Text("No customers..")
      )
    ],
  );
}
