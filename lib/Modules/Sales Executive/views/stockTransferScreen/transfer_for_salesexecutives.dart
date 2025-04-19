import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import '../../../../Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
import '../../../../Widgets/containerWidgets/petbottlesDropdownContainerTransferFrom.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controller/authProviderForSE.dart';
import '../../controller/salesExecutiveHomeScreenProvider.dart';
import 'TransferPreviewScreenForSalesExecutive.dart';
import '../../../../Widgets/containerWidgets/filled_EmptyGallonBottle_From_Widget.dart';

class TransferForSalesExecutives extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  TransferForSalesExecutives({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  final List<ValueNotifier<int>> countersFrom =
      List.generate(4, (_) => ValueNotifier<int>(0));
  final List<ValueNotifier<int>> countersTo =
      List.generate(4, (_) => ValueNotifier<int>(0));

  @override
  Widget build(BuildContext context) {
    final salesExecutiveProvider =
        Provider.of<SalesExecutiveHomeScreenProvider>(context);

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    List<String> generateRoutes() {
      return List.generate(
        55,
        (index) => 'Route-${101 + index}',
      );
    }

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Transfer',
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT15,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                color: whiteFFFF,
                child: Consumer<AuthProviderForSE>(
                  builder: (context32, seAuthPro, child) {
                    return Autocomplete<String>(
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        return seAuthPro.salesExecutiveAllRouteList
                            .where((route) => route
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase())).toList();
                      },
                      displayStringForOption: (option) => option,
                      fieldViewBuilder: (BuildContext context,
                          TextEditingController fieldTextEditingController,
                          FocusNode fieldFocusNode,
                          VoidCallback onFieldSubmitted) {
                        return TextField(
                          textAlign: TextAlign.left,
                          focusNode: fieldFocusNode,
                          controller: fieldTextEditingController,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                            border: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Color(0xFF545454)),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Color(0xFF545454)),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Color(0xFF545454)),
                            ),
                            hintText: "Select Routes",
                            hintStyle: TextStyle(
                              color: grey5454,
                              fontSize: 14,
                              fontFamily: 'Poppins',
                              fontWeight: wt500,
                              height: 0,
                            ),
                            suffixIcon: GestureDetector(
                              onTap: () {
                                fieldFocusNode.requestFocus();
                              },
                              child: const Icon(Icons.keyboard_arrow_down, color: grey5454),
                            ),
                          ),
                          style: TextStyle(fontWeight: wt400, fontSize: 14),
                        );
                      },
                      onSelected: (selection) {
                        // salesExecutiveProvider.updateSelectedRoute(selection);
                        print("Selected route: $selection");
                      },
                      optionsViewBuilder: (BuildContext context,
                          AutocompleteOnSelected<String> onSelected,
                          Iterable<String> options) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            child: Container(
                              width: width - 30,
                              height: 200,
                              color: Colors.white,
                              child: ListView.builder(
                                padding: const EdgeInsets.all(10.0),
                                itemCount: options.length,
                                itemBuilder: (BuildContext context58, int index) {
                                  final String option = options.elementAt(index);

                                  return GestureDetector(
                                    onTap: () {
                                      onSelected(option);
                                    },
                                    child: Container(
                                      color: Colors.white,
                                      height: 50,
                                      width: width - 30,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(option,
                                              style: TextStyle(
                                                  fontWeight: wt500, color: grey5454)),
                                          const SizedBox(height: 10),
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
                    );
                  },
                ),
              ),
            ),
            sizedBoxHT18,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text:
                        'Transfer To : ${salesExecutiveProvider.selectedRoute ?? "Route 102"}',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ),
              ],
            ),
            sizedBoxHT3,
            FileedEmptyGallonBottlesWidget_TO(
              backgroundColor: greenFFBA.withOpacity(0.70),
              data2: 'assets/bottleFilled_Img.png',
              text: 'Filled Five Gallon Bottle',
              counterNotifier: countersFrom[0],
              onIncrement: () => countersFrom[0].value++,
              onDecrement: () {
                if (countersFrom[0].value > 0) countersFrom[0].value--;
              },
            ),
            sizedBoxHT10,
            FileedEmptyGallonBottlesWidget_TO(
              backgroundColor: greenFFBA.withOpacity(0.70),
              data2: 'assets/bottleEmpty_Img.png',
              text: 'Empty Five Gallon Bottle',
              counterNotifier: countersFrom[1],
              onIncrement: () => countersFrom[1].value++,
              onDecrement: () {
                if (countersFrom[1].value > 0) countersFrom[1].value--;
              },
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, top: 17),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: salesExecutiveProvider.toggleDropdown,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          salesExecutiveProvider.isDropdownVisible
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: black1111,
                          weight: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            sizedBoxHT25,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 19),
              child: Divider(
                color: Colors.grey.withOpacity(0.34),
                thickness: 1,
                height: 1,
              ),
            ),
            if (salesExecutiveProvider.isDropdownVisible)
              petbottlesDropdownContainerTransfer_To(
                data1: '2',
                imageicon_1: 'package-sent.png',
              ),
            sizedBoxHT25,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text: 'Transfer From : Route 102',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ),
              ],
            ),
            FileedEmptyGallonBottlesWidget_From(
              backgroundColor: redFD0CA,
              data2: 'assets/bottleFilled_Img.png',
              text: 'Filled Five Gallon Bottle',
              counterNotifier: countersTo[2],
              onIncrement: () => countersTo[2].value++,
              onDecrement: () {
                if (countersTo[2].value > 0) countersTo[2].value--;
              },
            ),
            sizedBoxHT10,
            FileedEmptyGallonBottlesWidget_From(
              backgroundColor: redFD0CA,
              data2: 'assets/bottleEmpty_Img.png',
              text: 'Empty Five Gallon Bottle',
              counterNotifier: countersTo[3],
              onIncrement: () => countersTo[3].value++,
              onDecrement: () {
                if (countersTo[3].value > 0) countersTo[3].value--;
              },
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: salesExecutiveProvider.toggleDropdown2,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          salesExecutiveProvider.isDropdownVisible2
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: black1111,
                          weight: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (salesExecutiveProvider.isDropdownVisible2)
              petbottlesDropdownContainerTransfer_From(
                  data1: '2', imageicon_1: 'package-sent.png'),
            sizedBoxHT10,
            SizedBox(
              height: height / 15,
              width: width / 1.1,
              child: ElevatedButton(
                onPressed: () {
                  final filledCountFrom = countersFrom[0].value;
                  final emptyCountFrom = countersFrom[1].value;

                  final filledCountTo = countersTo[2].value;
                  final emptyCountTo = countersTo[3].value;

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          TransferPreviewScreenForSalesExecutives(
                        filledCount: filledCountFrom,
                        emptyCound: emptyCountFrom,
                        filledCountTo: filledCountTo,
                        emptyCoundTo: emptyCountTo,
                            addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue3F9D,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text_Widget(
                  text: "Continue",
                  fontSize: font14,
                  fontweight: wt600,
                  color: whiteFFFF,
                ),
              ),
            ),
            sizedBoxHT10
          ],
        ),
      ),
    );
  }
}
