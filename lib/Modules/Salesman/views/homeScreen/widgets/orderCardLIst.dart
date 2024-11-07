import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/containerWidgets/homeContainer_Widget.dart';

class OrderCardList extends StatelessWidget {
  OrderCardList({
    super.key,
  });
  var lenght = 1;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => sizedBoxHT10,
      itemCount: lenght,
      itemBuilder: (context, index) {
        return const HomeContainer_Widget();
      },
    );
  }
}
