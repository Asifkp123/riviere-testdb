import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/countCategoryContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/statistics_container.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/tableSection.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AgentOverviewDashboardSection extends StatelessWidget {
  const AgentOverviewDashboardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
                    child: Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: grey9B9B),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 17, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Job Role',
                            style: TextStyle(
                                color: black1111,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                          ),
                          const Icon(Icons.keyboard_arrow_down),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: grey9B9B),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 17, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Location',
                            style: TextStyle(
                                color: black1111,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                          ),
                          const Icon(Icons.keyboard_arrow_down),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: grey9B9B),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 17, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Status',
                            style: TextStyle(
                                color: black1111,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                          ),
                          const Icon(Icons.keyboard_arrow_down),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(flex: 5, child: SizedBox()),
            Expanded(
              flex: 2,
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
                  Expanded(
                    flex: 1,
                    child: Container(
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
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(
          height: 40,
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
            )),
            sizedBoxWT15,
            Expanded(
                child: CountCategoryContainer(
              categoryTitle: 'Staffs on Leave',
              count: 232,
            )),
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
                    Image.asset("assets/icons/excelIcon.png"),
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Row(
            children: [
              Expanded(flex: 3, child: StatisticsContainer()),
              SizedBox(
                width: 15,
              ),
              Expanded(flex: 10, child: TableSection())
            ],
          ),
        )
      ],
    );
  }
}
