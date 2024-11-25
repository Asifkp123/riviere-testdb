import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CallLoggTabBar extends StatelessWidget {
  final Function(String) onCategorySelected;
  final List<String> tabNames;

  // ["New", "Extra", "Return", "Lost", "Cancel"];

  CallLoggTabBar(
      {super.key, required this.onCategorySelected, required this.tabNames});

  @override
  Widget build(BuildContext context) {
    final categoryModel = Provider.of<HomeScreenController>(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: tabNames.map((tabName) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: InkWell(
            onTap: () {
              categoryModel.selectCallLoggTabCategory(tabName);
              onCategorySelected(tabName);
            },
            child: Container(
              width: 288,
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 1),
                    ),
                  ],
                  color: categoryModel.selectedCallLoggTabCategory == tabName
                      ? blue8ED0
                      : whiteFFFF,
                  borderRadius: BorderRadius.circular(16)),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    tabName == "Incoming"
                        ? Icon(
                            Icons.arrow_downward,
                            color: categoryModel.selectedCallLoggTabCategory ==
                                    tabName
                                ? Colors.white
                                : grey5454,
                          )
                        : Icon(
                            Icons.arrow_upward,
                            color: categoryModel.selectedCallLoggTabCategory ==
                                    tabName
                                ? Colors.white
                                : grey5454,
                          ),
                    Text_Widget(
                      text: tabName,
                      fontSize: 14,
                      fontweight: wt600,
                      color:
                          categoryModel.selectedCallLoggTabCategory == tabName
                              ? Colors.white
                              : grey5454,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
