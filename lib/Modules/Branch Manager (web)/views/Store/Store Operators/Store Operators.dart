import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Providers/branch_manager_provider.dart';
import 'Widget/AddStoreOperators.dart';

class StoreOperatorsScreenBranch extends StatelessWidget {
  StoreOperatorsScreenBranch({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BranchManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Container(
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
                  child: Flexible(
                    child: Row(
                      children: [
                        Container(
                          width: width / 3.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Color(0xFF9B9B9B).withOpacity(0.34),
                            ),
                          ),
                          child: Consumer<BranchManagerProvider>(
                            builder: (context, provider, child) {
                              return TextField(
                                onChanged: (value) {
                                  provider.filterStoreOperators(value);
                                },
                                controller: provider.searchControllerBm,
                                decoration: InputDecoration(
                                  prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
                                  suffixIcon: provider.filteredOperators.length !=
                                      provider.storeOperators.length
                                      ? IconButton(
                                    icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                                    onPressed: () {
                                      provider.clearSearch();
                                    },
                                  )
                                      : null,

                                  hintText: "Search Name, EMP ID",
                                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                                  filled: true,
                                  fillColor: Colors.transparent,
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 0, horizontal: 16),
                                  alignLabelWithHint: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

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
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                InkWell(
                    onTap: () {
                      // provider.showStoreOperatorScreen();
                      //  callNext(const StoreOperatorsInfoScreen(), context);
                    },
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: provider.filteredOperators.length,
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              mainAxisExtent: 150),
                      itemBuilder: (context, index) {
                        final operator = provider.filteredOperators[index];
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
                                    image: DecorationImage(
                                      image: operator.staffImage.isNotEmpty
                                          ? NetworkImage("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${operator.staffImage}",)
                                          : const AssetImage("assets/images/personimg.png")
                                      as ImageProvider,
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
                                        text: operator.staffName,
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
                                              text: operator.staffEmployeeId,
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
                                        text: operator.staffPhoneNumber,
                                        fontSize: font10,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                      ),
                                      const SizedBox(height: 4),
                                      Text_Widget(
                                        text: 'EID ${operator.staffEmiratesId}',
                                        fontSize: font10,
                                        fontweight: FontWeight.w400,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    // Container(
                                    //   padding: const EdgeInsets.symmetric(
                                    //       horizontal: 8, vertical: 10),
                                    //   decoration: BoxDecoration(
                                    //     shape: BoxShape.circle,
                                    //     border: Border.all(color: blue3F9D),
                                    //   ),
                                    //   child: const Icon(
                                    //     Icons.edit,
                                    //     color: blue3F9D,
                                    //     size: 17,
                                    //   ),
                                    // ),
                                    const SizedBox(height: 20),
                                    // Row(
                                    //   children: [
                                    //     Container(
                                    //       padding: const EdgeInsets.symmetric(
                                    //           horizontal: 5, vertical: 5),
                                    //       decoration: BoxDecoration(
                                    //         borderRadius:
                                    //             BorderRadius.circular(5),
                                    //         color: blueF3FF,
                                    //       ),
                                    //       child: const Text_Widget(
                                    //         text: '20',
                                    //         fontSize: 14,
                                    //       ),
                                    //     ),
                                    //     const SizedBox(width: 5),
                                    //     Container(
                                    //       padding: const EdgeInsets.symmetric(
                                    //           horizontal: 6, vertical: 5),
                                    //       decoration: BoxDecoration(
                                    //         borderRadius:
                                    //             BorderRadius.circular(5),
                                    //         color: greenC759,
                                    //       ),
                                    //       child: const Text_Widget(
                                    //         text: '18',
                                    //         fontSize: 14,
                                    //         color: whiteFFFF,
                                    //       ),
                                    //     ),
                                    //     const SizedBox(width: 5),
                                    //     Container(
                                    //       padding: const EdgeInsets.symmetric(
                                    //           horizontal: 8, vertical: 5),
                                    //       decoration: BoxDecoration(
                                    //         borderRadius:
                                    //             BorderRadius.circular(5),
                                    //         color: orange9500,
                                    //       ),
                                    //       child: const Text_Widget(
                                    //         text: '2',
                                    //         fontSize: 14,
                                    //         color: whiteFFFF,
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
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
          ),
        ),
      ),
    );
  }
}
