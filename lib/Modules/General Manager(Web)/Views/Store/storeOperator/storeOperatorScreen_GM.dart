import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showEditStoreOperatorDialog.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class StoreOperatorScreenGM extends StatelessWidget {
  const StoreOperatorScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Consumer<MainProvider>(
            builder: (context,value,child) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB)),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child:   Flexible(
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: height / 17,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Color(0xFF9B9B9B).withOpacity(0.34)),
                                ),
                                child: TextField(
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.search, color: grey9B9B, size: 20),
                                    hintText: "Search Name, EMP ID",
                                    hintStyle: TextStyle(color: grey9B9B, fontSize: 13),
                                    filled: true,
                                    fillColor: Colors.transparent,
                                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                                    alignLabelWithHint: true,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(child: sizedBoxWT8,)
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Store Operators',
                          fontSize: font14,
                          fontweight: FontWeight.w500,
                        ),
                        Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2C3F9D).withOpacity(1),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return Dialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Container(
                                        width: 500,
                                        height: 700,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(20),
                                          color: Colors.white,
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: ShowAddStoreOperatorsDialog(),
                                      ),
                                    );
                                  },
                                );
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.add_circle_outline_rounded,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'ADD Store Operator',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 8,
                          backgroundColor: blueF3FF,
                        ),
                        const SizedBox(
                          width: 2,
                        ),
                        Text_Widget(
                          text: 'Total',
                          fontSize: font12,
                          fontweight: FontWeight.w500,
                          color: grey5454,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        const CircleAvatar(
                          radius: 8,
                          backgroundColor: greenC759,
                        ),
                        const SizedBox(
                          width: 2,
                        ),
                        Text_Widget(
                          text: 'Closed',
                          fontSize: font12,
                          fontweight: FontWeight.w500,
                          color: grey5454,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        const CircleAvatar(
                          radius: 8,
                          backgroundColor: orange9500,
                        ),
                        const SizedBox(
                          width: 2,
                        ),
                        Text_Widget(
                          text: 'Pending',
                          fontSize: font12,
                          fontweight: FontWeight.w500,
                          color: grey5454,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    InkWell(
                        onTap: () {
                          value.showStoreOperatorScreenGM();
                          //  callNext(const StoreOperatorsInfoScreen(), context);
                        },
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 20,
                          shrinkWrap: true,
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              mainAxisExtent: 150),
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 20),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: greyEBEB,
                                  ),
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 80,
                                      width: 80,
                                      decoration: BoxDecoration(
                                        color: const Color(0xff26008ED0),
                                        borderRadius: BorderRadius.circular(12),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                              "assets/images/personimg.png"),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: 'Ahsan Abdullah',
                                            fontSize: font14,
                                            fontweight: FontWeight.w500,
                                          ),
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'EMP ID ',
                                                  style: TextStyle(
                                                    fontSize: font10,
                                                    fontWeight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: '1030',
                                                  style: TextStyle(
                                                    fontSize: font12,
                                                    fontWeight: FontWeight.w600,
                                                    color: blue8ED0,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text_Widget(
                                            text: '055 7483347',
                                            fontSize: font10,
                                            fontweight: FontWeight.w400,
                                            color: grey5454,
                                          ),
                                          const SizedBox(height: 4),
                                          Text_Widget(
                                            text: 'EID 784 9876 1234567 1',
                                            fontSize: font10,
                                            fontweight: FontWeight.w400,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap:  ()  {

                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return Dialog(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    child: Container(
                                                      width: 500,
                                                      height: 700,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(20),
                                                        color: Colors.white,
                                                      ),
                                                      clipBehavior: Clip.antiAlias,
                                                      child: ShowEditStoreOperatorsDialog(),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 10),
                                            decoration: BoxDecoration(
                                              color: blue8ED0,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                            Icons.edit_outlined,
                                              color: whiteFFFF,
                                              size: 17,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 5, vertical: 5),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(5),
                                                color: blueF3FF,
                                              ),
                                              child: const Text_Widget(
                                                text: '20',
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(width: 5),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 6, vertical: 5),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(5),
                                                color: greenC759,
                                              ),
                                              child: const Text_Widget(
                                                text: '18',
                                                fontSize: 14,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                            const SizedBox(width: 5),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 8, vertical: 5),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(5),
                                                color: orange9500,
                                              ),
                                              child: const Text_Widget(
                                                text: '2',
                                                fontSize: 14,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ))
                  ],
                ),
              );
            }
          ),
        ),
      ),
    );
  }
}


