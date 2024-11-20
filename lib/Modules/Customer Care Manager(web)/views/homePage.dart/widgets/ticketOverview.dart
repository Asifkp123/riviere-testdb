import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/buttonContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/categoryContainer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Ticketoverview extends StatelessWidget {
  const Ticketoverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 180.0),
          child: Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              decoration: BoxDecoration(
                  color: Color(0xFFEBEBEB),
                  borderRadius: BorderRadius.circular(26)),
              child: TextFormField(
                decoration: InputDecoration(
                    // contentPadding: EdgeInsets.all(16),
                    hintStyle:
                        TextStyle(fontSize: 12.5, fontWeight: FontWeight.w400),
                    hintText: 'Mobile Number or Customer ID',
                    border: InputBorder.none,
                    suffixIcon: Container(
                      width: 103,
                      decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(25)),
                      padding: EdgeInsets.symmetric(horizontal: 17),
                      child: Row(
                        children: [
                          Text_Widget(
                            text: "Search",
                            fontSize: 12.5,
                            fontweight: FontWeight.w500,
                            color: whiteFFFF,
                          ),
                          Icon(
                            Icons.search,
                            size: 18,
                            color: whiteFFFF,
                          )
                        ],
                      ),
                    )),
              )),
        ),
        SizedBox(
          height: 40,
        ),
        Row(
          children: [
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                scale: 4,
                iconColor: Color(0xFFED5802),
                cancelledVisibility: false,
                deleverdVisibility: true,
                pendingVisibility: true,
                totalVisibility: true,
                cancelledCount: 0,
                deliveredCount: 600,
                pendingCount: 200,
                categoryTitle: 'Total Raised Tickets',
                iconBgColor: const Color.fromARGB(26, 219, 128, 0),
                iconImg: 'assets/icons/ticket.png',
                totalCount: 800,
              ),
            ),
            SizedBox(
              width: 35,
            ),
            Expanded(
              child: CategoryContainer(
                completedVisibility: true,
                scale: 1.2,
                iconColor: blue8ED0,
                cancelledVisibility: false,
                deleverdVisibility: false,
                pendingVisibility: true,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 5,
                pendingCount: 2,
                categoryTitle: 'Agents',
                iconBgColor: const Color.fromARGB(31, 0, 142, 208),
                iconImg: 'assets/icons/customers_Icon.png',
                totalCount: 50,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 8,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text_Widget(
            text: "Today’s Overview",
            fontSize: 20,
            fontweight: FontWeight.w600,
          ),
        ),
        SizedBox(
          height: 18,
        ),
        Row(
          children: [
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                scale: 0.8,
                iconColor: blue66FF,
                cancelledVisibility: true,
                deleverdVisibility: true,
                pendingVisibility: true,
                totalVisibility: true,
                cancelledCount: 2,
                deliveredCount: 60,
                pendingCount: 22,
                categoryTitle: 'Phone Orders',
                iconBgColor: const Color.fromARGB(20, 0, 102, 255),
                iconImg: 'assets/icons/order.png',
                totalCount: 600,
              ),
            ),
            SizedBox(
              width: 35,
            ),
            Expanded(
              child: CategoryContainer(
                completedVisibility: true,
                scale: 1,
                iconColor: Color(0xFF00C6E1),
                cancelledVisibility: false,
                deleverdVisibility: false,
                pendingVisibility: true,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 2,
                pendingCount: 8,
                categoryTitle: 'Location Shifted Customers',
                iconBgColor: Color.fromARGB(28, 0, 199, 225),
                iconImg: 'assets/icons/shiftCustomer_Icon.png',
                totalCount: 10,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 35,
        ),
        Row(
          children: [
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                scale: 1,
                iconColor: Color(0xFFF49E01),
                cancelledVisibility: false,
                deleverdVisibility: true,
                pendingVisibility: true,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 80,
                pendingCount: 22,
                categoryTitle: 'Pending Task',
                iconBgColor: Color.fromARGB(51, 219, 211, 0),
                iconImg: 'assets/icons/pendingTask.png',
                totalCount: 102,
              ),
            ),
            SizedBox(
              width: 35,
            ),
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                iconColor: blue3F9D,
                cancelledVisibility: false,
                deleverdVisibility: false,
                pendingVisibility: false,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 100,
                pendingCount: 100,
                categoryTitle: 'New Customers',
                iconBgColor: const Color.fromARGB(22, 44, 63, 157),
                iconImg: 'assets/icons/group_add.png',
                totalCount: 50,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 35,
        ),
        Row(
          children: [
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                iconColor: black0000,
                cancelledVisibility: false,
                deleverdVisibility: false,
                pendingVisibility: false,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 100,
                pendingCount: 100,
                categoryTitle: 'Other Call',
                iconBgColor: Color.fromARGB(20, 112, 112, 112),
                iconImg: 'assets/icons/more.png',
                totalCount: 50,
              ),
            ),
            SizedBox(
              width: 35,
            ),
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                scale: 1,
                iconColor: Color(0xFFDBD300),
                cancelledVisibility: false,
                deleverdVisibility: false,
                pendingVisibility: false,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 100,
                pendingCount: 100,
                categoryTitle: 'Customer on Vacation',
                iconBgColor: Color.fromARGB(40, 219, 212, 0),
                iconImg: 'assets/icons/markVacation_Img.png',
                totalCount: 20,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 35,
        ),
        Row(
          children: [
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                iconColor: Color(0xFFB11F9F),
                cancelledVisibility: false,
                deleverdVisibility: false,
                pendingVisibility: false,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 100,
                pendingCount: 100,
                categoryTitle: 'Existing Customer',
                iconBgColor: Color(0xFFF8E9F6),
                iconImg: 'assets/icons/person.png',
                totalCount: 4,
              ),
            ),
            SizedBox(
              width: 35,
            ),
            Expanded(
              child: CategoryContainer(
                completedVisibility: false,
                scale: 1,
                iconColor: Color(0xFF200DED),
                cancelledVisibility: false,
                deleverdVisibility: false,
                pendingVisibility: false,
                totalVisibility: true,
                cancelledCount: 100,
                deliveredCount: 100,
                pendingCount: 100,
                categoryTitle: 'Split Account',
                iconBgColor: Color(0xFFEEECFE),
                iconImg: 'assets/icons/doubleArrow.png',
                totalCount: 2,
              ),
            ),
          ],
        ),
        
      ],
    );
  }
}
