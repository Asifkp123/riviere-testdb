import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/containerWidgets/homeContainer_Widget.dart';

class OrderCardList extends StatelessWidget {
  OrderCardList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => sizedBoxHT10,
      itemCount: 1,
      itemBuilder: (context, index) {
        return HomeContainer_Widget();
      },
    );
  }
}
