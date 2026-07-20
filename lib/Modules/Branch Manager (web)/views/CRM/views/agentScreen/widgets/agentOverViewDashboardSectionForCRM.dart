import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/widgets/CountCategotyContainer.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/widgets/StatisticsContainer.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/widgets/TableSection.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AgentOverviewDashboardSectionForCRM extends StatelessWidget {
  AgentOverviewDashboardSectionForCRM(
      {super.key, required this.showDatepicker});
  final bool showDatepicker;

  final List<String> statusItems = ['Status 1', 'Status 2', 'Status 3'];

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeScreenProvider>(context);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                flex: 8,
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26.0),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              spreadRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 27, vertical: 12),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: grey9B9B,
                            ),
                            hintText: 'Search Staff Name, Employee ID',
                            hintStyle: TextStyle(
                                color: grey9B9B,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: grey9B9B),
                              borderRadius: BorderRadius.circular(26.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: grey9B9B),
                              borderRadius: BorderRadius.circular(26.0),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: grey9B9B),
                              borderRadius: BorderRadius.circular(26.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                        flex: 1,
                        child: DropdownButtonExample(
                          options: ['Job Roll', 'Telephone', 'Watti', 'Both'],
                          initialValue: 'Job Roll',
                        )),
                    const SizedBox(width: 16.0),
                    Expanded(
                        flex: 1,
                        child: DropdownButtonExample(
                          options: ['Location', 'India', 'UAE'],
                          initialValue: 'Location',
                        )),
                    const SizedBox(width: 16.0),
                    Expanded(
                        flex: 1,
                        child: DropdownButtonExample(
                          options: ['Status', 'Active', 'Leave', 'Vacation'],
                          initialValue: 'Status',
                        )),
                    showDatepicker == false
                        ? Expanded(
                            flex: 3,
                            child: Row(
                              children: [
                                SizedBox(width: 16.0),
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectDay(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors
                                            .white, // Replace with your actual color
                                        border: Border.all(
                                            color: Colors
                                                .grey), // Replace with your actual color
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_today,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider.formattedSelectedDay,
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectWeek(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: whiteFFFF,
                                        border: Border.all(color: grey9B9B),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.date_range,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider.formattedSelectedWeek,
                                            style: TextStyle(fontSize: 15),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                // Expanded(flex: 3, child: SizedBox()),
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectMonth(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors
                                            .white, // Replace with your actual color
                                        border: Border.all(
                                            color: Colors
                                                .grey), // Replace with your actual color
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month_outlined,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider.formattedSelectedWeek,
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Expanded(flex: 3, child: SizedBox()),
                  ],
                ),
              ),
              SizedBox(width: 16.0),
              // Expanded(flex: 1, child: SizedBox()),
              Expanded(
                flex: 1,
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(27)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search,
                              color: whiteFFFF,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: 'Search',
                              fontSize: 15,
                              fontweight: FontWeight.w500,
                              color: whiteF4F4,
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                  ],
                ),
              ),
              Container(
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: blue3F9D,
                  ),
                  child: Icon(
                    Icons.replay,
                    size: 30,
                    color: whiteFFFF,
                  )),
            ],
          ),
          SizedBox(
            height: 30,
          ),
          Row(
            children: [
              Expanded(
                  child: CountCategoryContainer(
                categoryTitle: 'Total Calls',
                count: 232,
              )),
              sizedBoxWT15,
              Expanded(
                  child: const CountCategoryContainer(
                categoryTitle: 'Ticket Handled',
                count: 232,
              )),
              sizedBoxWT15,
              Expanded(
                  child: CountCategoryContainer(
                categoryTitle: 'Total Staffs',
                count: 232,
              )),
              sizedBoxWT15,
              Expanded(
                  child: CountCategoryContainer(
                categoryTitle: 'Active Staffs',
                count: 232,
              )),
              sizedBoxWT15,
              Expanded(
                child: CountCategoryContainer(
                  categoryTitle: 'Staffs on Vacation',
                  count: 232,
                ),
              ),
              sizedBoxWT15,
              Expanded(
                child: CountCategoryContainer(
                  categoryTitle: 'Staffs on Leave',
                  count: 232,
                ),
              ),
              sizedBoxWT15,
              Expanded(
                  child: InkWell(
                onTap: () {},
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                      color: blue3F9D, borderRadius: BorderRadius.circular(27)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/web/icons/excelIcon.png"),
                      sizedBoxWT5,
                      Text_Widget(
                        text: 'Download',
                        fontSize: 15,
                        fontweight: FontWeight.w500,
                        color: whiteF4F4,
                      )
                    ],
                  ),
                ),
              )),
            ],
          ),
          SizedBox(
            height: 30,
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: Row(
                children: [
                  SizedBox(width: 400, child: StatisticsContainer()),
                  SizedBox(
                    width: 15,
                  ),
                  Expanded(flex: 10, child: TableSection())
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
