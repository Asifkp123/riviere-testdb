import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/newHomeContainer.dart';

import '../../salesDetails_Screen.dart';

class SalesHomeScreen_salesExecutive extends StatelessWidget {
  const SalesHomeScreen_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 5,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
              onTap: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) => CustomerDetailsScreen()),
                // );
              },
              child: const NewHomeContainer_Widget());
        });
  }
}
