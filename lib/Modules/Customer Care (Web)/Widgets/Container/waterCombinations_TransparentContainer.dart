import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Admin(web)/controllers/admin_controllers.dart';

class waterCombinations_TransparentContainer extends StatelessWidget {
  const waterCombinations_TransparentContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: AlertDialog(
        backgroundColor: black1111.withValues(alpha: .7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.water_drop,
                      color: whiteFFFF,
                    ),
                    sizedBoxWT5,
                    Text_Widget(
                      text: "Compositions",
                      fontSize: font16,
                      fontweight: wt600,
                      color: whiteFFFF,
                    )
                  ],
                ),
                InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: CircleAvatar(
                    backgroundColor: grey5454.withOpacity(.5),
                    radius: 15,
                    child: const Icon(
                      Icons.close,
                      color: whiteFFFF,
                      size: 12,
                    ),
                  ),
                )
              ],
            ),
            sizedBoxHT20,
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child:
                Consumer<AdminProvider>(builder: (context, adminPro, child) {
                  if (adminPro.isLoadingComposition) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.white,),
                    );
                  }
                  if (adminPro.isLoadingComposition == false &&
                      adminPro.compositions.isEmpty) {
                    return const Center(
                      child: Text(
                        "No Composition Added yet!",
                        style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w500,color: Colors.white),
                      ),
                    );
                  }
                  var compositions = adminPro.compositions;
                  final verticalController = ScrollController();
                  final horizontalController = ScrollController();
                  return Scrollbar(
                    controller: verticalController,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: verticalController,
                      scrollDirection: Axis.vertical,
                      child: Scrollbar(
                        controller: horizontalController,
                        thumbVisibility: true,
                        notificationPredicate: (notif) => notif.depth == 1,
                        child: SingleChildScrollView(
                          controller: horizontalController,
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            dataRowMinHeight: 30,
                            dataRowMaxHeight: double.infinity,
                            headingRowColor: WidgetStateProperty.all( Colors.white),
                            border:
                            TableBorder.all(color: Colors.white, width: 1.5),
                            columns: const [
                              DataColumn(
                                  label: Text(
                                    'SL',
                                    style: TextStyle(
                                        color: black1111,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  )),
                              DataColumn(
                                  label: Text(
                                    'Composition',
                                    style: TextStyle(
                                        color: black1111,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  )),
                              DataColumn(
                                  label: Text(
                                    '(Approx.) in mg/L',
                                    style: TextStyle(
                                        color: black1111,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  )),
                              DataColumn(
                                label: Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      'التركيب',
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        color: black1111,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            rows: List.generate(compositions.length, (index) {
                              // final model = agreementProvider.filterServiceAgreementReportList[index];

                              return DataRow(
                                color: WidgetStateProperty.all(Colors.transparent),
                                cells: [
                                  DataCell(Text('${index + 1}',style: const TextStyle(
                              color:Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                              )),
                                  DataCell(Text(
                                    compositions[index].en,
                                    style: const TextStyle(
                                        color:Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  )),
                                  DataCell(Text(
                                    compositions[index].value,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  )),
                                  DataCell(
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        compositions[index].ar,
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
