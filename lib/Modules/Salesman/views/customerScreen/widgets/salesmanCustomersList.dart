import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomerdDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

class Salesmancustomerslist extends StatelessWidget {
  const Salesmancustomerslist({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomerDetailsScreenForSalesman(),
                  ));
            },
            child: SalesManCustomerDetailCard()),
        separatorBuilder: (context, index) => SizedBox(
              height: 14,
            ),
        itemCount: 5);
  }
}
