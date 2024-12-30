import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class Missingadjustmenttabscreen extends StatelessWidget {
  const Missingadjustmenttabscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    return Container(
      child: Column(
        children: [
          _getMissingTabScreen(
              provider.selectedCompanyAdjustmentTabOne, context)
        ],
      ),
    );
  }
}

Widget _getMissingTabScreen(String category, BuildContext context) {
  switch (category) {
    case "Pending":
      return PendingMissingAdjustmentScreen();
    case "Approved":
      return ApprovedMissingAdjustmentScreen();
    case "Rejected":
      return RejectedMissingAdjustmentScreen();
    default:
      return const Center(child: Text("No Data Available"));
  }
}

class RejectedMissingAdjustmentScreen extends StatelessWidget {
  const RejectedMissingAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        sizedBoxHT10,
        ListView.builder(
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/location.png',
                                          width: 24,
                                          height: 24,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          child: Text_Widget(
                                            text: 'Dubai',
                                            fontSize: 14,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Text_Widget(
                                      text: 'Arif Khan',
                                      fontSize: 14,
                                      fontweight: wt500,
                                      color: grey5454,
                                    )
                                  ],
                                ),
                              ),
                              Flexible(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/icons/routeIcon.png',
                                          width: 24,
                                          height: 24,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          // Added Flexible
                                          child: Text_Widget(
                                            text: 'Route 109',
                                            fontSize: 14,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: '40 AED',
                                    fontSize: 14,
                                    fontweight: wt500,
                                    color: red3B30,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: '23/08/2025',
                                    fontSize: 14,
                                    color: grey5454,
                                    fontweight: wt500,
                                  )
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text_Widget(
                                  text: 'Remark',
                                  fontSize: 14,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                              ),
                              Text(
                                '5', // Display the counter at the index
                                style: const TextStyle(fontSize: 24),
                              ),
                            ],
                          ),
                          sizedBoxHT15,
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text_Widget(
                              text: 'Remark Text',
                              fontSize: 14,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        )
      ],
    );
  }
}

class PendingMissingAdjustmentScreen extends StatelessWidget {
  const PendingMissingAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
          return ListView.builder(
            itemCount: 3,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            'assets/images/location.png',
                                            width: 24,
                                            height: 24,
                                            color: black1111,
                                          ),
                                          sizedBoxWT5,
                                          Flexible(
                                            child: Text_Widget(
                                              text: 'Dubai',
                                              fontSize: 14,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                          )
                                        ],
                                      ),
                                      sizedBoxHT20,
                                      Text_Widget(
                                        text: 'Arif Khan',
                                        fontSize: 14,
                                        fontweight: wt500,
                                        color: grey5454,
                                      )
                                    ],
                                  ),
                                ),
                                Flexible(
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            'assets/icons/routeIcon.png',
                                            width: 24,
                                            height: 24,
                                            color: black1111,
                                          ),
                                          sizedBoxWT5,
                                          Flexible(
                                            // Added Flexible
                                            child: Text_Widget(
                                              text: 'Route 109',
                                              fontSize: 14,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text_Widget(
                                      text: '40 AED',
                                      fontSize: 14,
                                      fontweight: wt500,
                                      color: red3B30,
                                    ),
                                    sizedBoxHT20,
                                    Text_Widget(
                                      text: '23/08/2025',
                                      fontSize: 14,
                                      color: grey5454,
                                      fontweight: wt500,
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT20,
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text_Widget(
                                    text: 'Filled Five Gallon Bottle',
                                    fontSize: 14,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Decrement Button
                                    ElevatedButton(
                                      onPressed: () =>
                                          provider.decrement(index),
                                      style: ElevatedButton.styleFrom(
                                        shape: const CircleBorder(),
                                        backgroundColor: blueF3FF,
                                        foregroundColor: blue3F9D,
                                      ),
                                      child: const Icon(Icons.remove),
                                    ),
                                    const SizedBox(width: 5),
                                    // Counter Display
                                    Text(
                                      '${provider.getCounter(index)}', // Display the counter at the index
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                    const SizedBox(width: 5),
                                    // Increment Button
                                    ElevatedButton(
                                      onPressed: () =>
                                          provider.increment(index),
                                      style: ElevatedButton.styleFrom(
                                        shape: const CircleBorder(),
                                        backgroundColor: blueF3FF,
                                        foregroundColor: blue3F9D,
                                      ),
                                      child: const Icon(Icons.add),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8.5,
                                      horizontal: 92.5,
                                    ),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(28),
                                        border: Border.all(
                                            color: grey5454, width: 0.6)),
                                    child: Center(
                                        child: Text_Widget(
                                      text: 'Reject',
                                      fontSize: 14,
                                      fontweight: wt600,
                                      color: red3B30,
                                    )),
                                  ),
                                ),
                                SizedBox(width: 25),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8.5,
                                      horizontal: 92.5,
                                    ),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(28),
                                        border: Border.all(
                                            color: grey5454, width: 0.6)),
                                    child: Center(
                                        child: Text_Widget(
                                      text: 'Approve',
                                      fontSize: 14,
                                      fontweight: wt600,
                                      color: greenC759,
                                    )),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        })
      ],
    );
  }
}

class ApprovedMissingAdjustmentScreen extends StatelessWidget {
  const ApprovedMissingAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        ListView.builder(
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/location.png',
                                          width: 24,
                                          height: 24,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          child: Text_Widget(
                                            text: 'Dubai',
                                            fontSize: 14,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Text_Widget(
                                      text: 'Arif Khan',
                                      fontSize: 14,
                                      fontweight: wt500,
                                      color: grey5454,
                                    )
                                  ],
                                ),
                              ),
                              Flexible(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/icons/routeIcon.png',
                                          width: 24,
                                          height: 24,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          // Added Flexible
                                          child: Text_Widget(
                                            text: 'Route 109',
                                            fontSize: 14,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: '40 AED',
                                    fontSize: 14,
                                    fontweight: wt500,
                                    color: red3B30,
                                  ),
                                  sizedBoxHT20,
                                  SizedBox()
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text_Widget(
                                  text: 'Filled Five Gallon Bottle',
                                  fontSize: 14,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                              ),
                              Text(
                                '12', // Display the counter at the index
                                style: const TextStyle(fontSize: 24),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: '23/08/2025',
                                fontSize: 14,
                                color: grey5454,
                                fontweight: wt500,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        )
      ],
    );
  }
}
