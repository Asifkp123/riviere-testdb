import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/customerDetailScreenTwo.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpHomeContainer.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/newHomeContainer.dart';

import '../../salesDetails_Screen.dart';

class FollowUpHomeScreen_salesExecutive extends StatelessWidget {
  const FollowUpHomeScreen_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 5,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CustomerDetailsScreenTwo()));
              },
              child: const FollowUpHomeContainer_Widget());
        });
  }
}
