import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/widgets/DropDouwnButtonExapmle.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/EditProfileDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/changeRollDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/countCategoryContainer.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AgentOverviewStaticSection extends StatefulWidget {
  const AgentOverviewStaticSection({super.key});

  @override
  State<AgentOverviewStaticSection> createState() =>
      _AgentOverviewStaticSectionState();
}

class _AgentOverviewStaticSectionState
    extends State<AgentOverviewStaticSection> {
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeScreenController>(context);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 15;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  SizedBox(
                    width: 400,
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
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          SizedBox(
                              width: 150,
                              child: DropdownButtonExample(
                                options: [
                                  'Job Roll',
                                  'Telephone',
                                  'Watti',
                                  'Both'
                                ],
                                initialValue: 'Job Roll',
                              )),
                          const SizedBox(width: 16.0),
                          SizedBox(
                              width: 150,
                              child: DropdownButtonExample(
                                options: ['Location', 'India', 'UAE'],
                                initialValue: 'Location',
                              )),
                          const SizedBox(width: 16.0),
                          SizedBox(
                              width: 150,
                              child: DropdownButtonExample(
                                options: [
                                  'Status',
                                  'Active',
                                  'Leave',
                                  'Vacation'
                                ],
                                initialValue: 'Status',
                              )),
                          SizedBox(width: 16.0),
                          SizedBox(
                            width: 150,
                            child: InkWell(
                              onTap: () {
                                homeProvider.selectDay(context);
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors
                                      .white, // Replace with your actual color
                                  border: Border.all(
                                      color: Colors
                                          .grey), // Replace with your actual color
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                          SizedBox(
                            width: 150,
                            child: InkWell(
                              onTap: () {
                                homeProvider.selectWeek(context);
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: whiteFFFF,
                                  border: Border.all(color: grey9B9B),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                          SizedBox(
                            width: 150,
                            child: InkWell(
                              onTap: () {
                                homeProvider.selectMonth(context);
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors
                                      .white, // Replace with your actual color
                                  border: Border.all(
                                      color: Colors
                                          .grey), // Replace with your actual color
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      size: 24,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      homeProvider.formattedSelectedMonth,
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
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 16.0),
            // Expanded(flex: 2, child: SizedBox()),
            Row(
              children: [
                SizedBox(
                  width: 150,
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
                SizedBox(
                  width: 50,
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
        Flexible(
          fit: FlexFit.tight,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal, // Enable horizontal scrolling
            child: Consumer<MainProvider>(
              builder: (context, val, _) {
                final headings = [
                  "SL.No",
                  "Photo",
                  "Name",
                  "      ",
                  "Employee Id",
                  "Username",
                  "Password",
                  "Mobile Number",
                  "Whatsapp Number",
                  "Emirates Id",
                  "Location",
                  "Ticket Holded",
                  "Resolved",
                  "Pending",
                  "Telephone Support",
                  "Whatsapp Support",
                  "Hours Logged",
                  "Status",
                  "Change Roll",
                  "Edit Profile"
                ];

                final rowData = [
                  [
                    "1",
                    "Profile",
                    "Salman Faris",
                    "Call",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Active",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "2",
                    "Profile",
                    "Salman Faris",
                    "Whatsapp",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "On Vacation",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "3",
                    "Profile",
                    "Salman Faris",
                    "Call or Whatsapp",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Leave",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "4",
                    "Profile",
                    "Salman Faris",
                    "Call",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Resigned",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "1",
                    "Profile",
                    "Salman Faris",
                    "Call",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Active",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "2",
                    "Profile",
                    "Salman Faris",
                    "Whatsapp",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "On Vacation",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "3",
                    "Profile",
                    "Salman Faris",
                    "Call or Whatsapp",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Leave",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "4",
                    "Profile",
                    "Salman Faris",
                    "Call",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Resigned",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "1",
                    "Profile",
                    "Salman Faris",
                    "Call",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Active",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "2",
                    "Profile",
                    "Salman Faris",
                    "Whatsapp",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "On Vacation",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "3",
                    "Profile",
                    "Salman Faris",
                    "Call or Whatsapp",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Leave",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                  [
                    "4",
                    "Profile",
                    "Salman Faris",
                    "Call",
                    "10265",
                    "SalmanFaris",
                    "10256",
                    "+971 2-8765432",
                    "+971 2-8765432",
                    "10265",
                    "Dubai",
                    "50",
                    "40",
                    "10",
                    "8(Hr)",
                    "0(Hr)",
                    "8",
                    "Resigned",
                    "Change Roll Data",
                    "Edit Profile Data"
                  ],
                ];

                final List<TableRow> dataRows = [];
                for (int index = 0; index < rowData.length; index++) {
                  dataRows.add(
                    _buildTableRow(
                      context,
                      rowData[index],
                      isHeading: false,
                      isOddRow: index % 2 == 1,
                    ),
                  );
                }

                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Table(
                    border: const TableBorder.symmetric(
                      inside: BorderSide(color: Colors.transparent, width: 1),
                    ),
                    columnWidths: {
                      for (int i = 0; i < headings.length; i++)
                        i: const FixedColumnWidth(150),
                    },
                    children: [
                      _buildTableRow(context, headings, isHeading: true),
                      ...dataRows, // Data rows
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

TableRow _buildTableRow(
  context,
  List<String> cells, {
  required bool isHeading,
  bool isOddRow = false,
}) {
  return TableRow(
    decoration: BoxDecoration(
      color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
    ),
    children: cells.map((cell) {
      Widget content;
      cell == 'Profile'
          ? content = Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/image 36.png'),
                  )),
            )
          : cell == "Active"
              ? content = Container(
                  alignment: Alignment.center,
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: greenFFC7,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    cell,
                    style: GoogleFonts.poppins(
                      fontWeight: wt600,
                      fontSize: font12,
                      color: black1111,
                    ),
                  ),
                )
              : cell == "Leave"
                  ? content = Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 12),
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(195, 236, 255, 1),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        cell,
                        style: GoogleFonts.poppins(
                          fontWeight: wt600,
                          fontSize: font12,
                          color: black1111,
                        ),
                      ),
                    )
                  : cell == "On Vacation"
                      ? content = Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(255, 204, 0, 0.7),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            cell,
                            style: GoogleFonts.poppins(
                              fontWeight: wt600,
                              fontSize: font12,
                              color: black1111,
                            ),
                          ),
                        )
                      : cell == "Resigned"
                          ? content = Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 12),
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(255, 203, 200, 1),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                cell,
                                style: GoogleFonts.poppins(
                                  fontWeight: wt600,
                                  fontSize: font12,
                                  color: black1111,
                                ),
                              ),
                            )
                          : cell == "Call"
                              ? content = Container(
                                  alignment: Alignment.center,
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/icons/phonelogo.png",
                                        scale: 2.5,
                                      ),
                                    ],
                                  ))
                              : cell == "Whatsapp"
                                  ? content = Container(
                                      alignment: Alignment.center,
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            "assets/icons/Whatsapplogo.png",
                                            scale: 2.5,
                                          ),
                                        ],
                                      ))
                                  : cell == "Call or Whatsapp"
                                      ? content = Container(
                                          alignment: Alignment.center,
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                "assets/icons/phonelogo.png",
                                                scale: 2.5,
                                              ),
                                              sizedBoxWT3,
                                              Image.asset(
                                                "assets/icons/Whatsapplogo.png",
                                                scale: 2.5,
                                              )
                                            ],
                                          ))
                                      : cell == "Edit Profile Data"
                                          ? content = InkWell(
                                              onTap: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (context) =>
                                                      EditProfileDialog(),
                                                );
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 6,
                                                        horizontal: 12),
                                                decoration: BoxDecoration(
                                                  color: blue3F9D,
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                ),
                                                child: Text(
                                                  'Edit',
                                                  style: GoogleFonts.poppins(
                                                    fontWeight: wt600,
                                                    fontSize: font12,
                                                    color: whiteFFFF,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : cell == "Change Roll Data"
                                              ? content = InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (context) =>
                                                          ChangeRollDialog(),
                                                    );
                                                  },
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 6,
                                                        horizontal: 12),
                                                    decoration: BoxDecoration(
                                                      color: Color.fromRGBO(
                                                          0, 142, 208, 1),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Image.asset(
                                                          'assets/icons/change_circle.png',
                                                          scale: 1,
                                                          color: whiteFFFF,
                                                        ),
                                                        sizedBoxWT3,
                                                        Text(
                                                          "Change",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            fontWeight: wt600,
                                                            fontSize: font12,
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              : content = Container(
                                                  alignment: Alignment.center,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 6,
                                                      horizontal: 12),
                                                  child: Text(
                                                    cell,
                                                    textAlign: TextAlign.center,
                                                    softWrap: false,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: GoogleFonts.poppins(
                                                      fontWeight: wt500,
                                                      fontSize: font12,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                );

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: content,
      );
    }).toList(),
  );
}
