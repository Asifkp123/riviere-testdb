import 'dart:developer';
import 'dart:typed_data';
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
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final homeProvider = Provider.of<HomeScreenProvider>(context, listen: false);
      homeProvider.fetchCustomerCareStaff();
      homeProvider.fetchDashboardStats();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    final homeProvider = Provider.of<HomeScreenProvider>(context, listen: false);
    print("Scroll Position: ${_scrollController.position.pixels} / ${_scrollController.position.maxScrollExtent}, hasMore: ${homeProvider.hasMore}, isLoadingMore: ${homeProvider.isLoadingMore}");
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (homeProvider.hasMore && !homeProvider.isLoadingMore) {
        print("Triggering load more...");
        homeProvider.fetchCustomerCareStaff(isLoadMore: true);
        
        // Scroll down to reveal the loading indicator
        Future.delayed(const Duration(milliseconds: 100), () {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeScreenProvider>(context);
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
                        controller: homeProvider.staffSearchController,
                        onChanged: (value) {
                          homeProvider.filterStaffList();
                        },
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
                              width: 180,
                              child: DropdownButtonExample(
                                options: const [
                                  'Customer Care Type',
                                  'Telephone',
                                  'Wati',
                                  'Both'
                                ],
                                initialValue: homeProvider.selectedJobRoleFilter ?? 'Customer Care Type',
                                onChanged: (value) {
                                  homeProvider.updateJobRoleFilter(value);
                                },
                              )),
                          const SizedBox(width: 16.0),
                          // SizedBox(
                          //     width: 150,
                          //     child: DropdownButtonExample(
                          //       options: homeProvider.uniqueLocations,
                          //       initialValue: 'Location',
                          //       onChanged: (value) {
                          //         homeProvider.updateLocationFilter(value);
                          //       },
                          //     )),
                          // const SizedBox(width: 16.0),
                          SizedBox(
                              width: 150,
                              child: DropdownButtonExample(
                                options: const [
                                  'Status',
                                  'Active',
                                  'On Vacation',
                                ],
                                initialValue: homeProvider.selectedStatusFilter ?? 'Status',
                                onChanged: (value) {
                                  homeProvider.updateStatusFilter(value);
                                },
                              )),
                          SizedBox(width: 16.0),
                          // SizedBox(
                          //   width: 150,
                          //   child: InkWell(
                          //     onTap: () {
                          //       homeProvider.selectDay(context);
                          //     },
                          //     child: Container(
                          //       padding:
                          //           const EdgeInsets.symmetric(vertical: 12),
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(30),
                          //         color: Colors
                          //             .white, // Replace with your actual color
                          //         border: Border.all(
                          //             color: Colors
                          //                 .grey), // Replace with your actual color
                          //       ),
                          //       child: Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Icon(
                          //             Icons.calendar_today,
                          //             size: 24,
                          //           ),
                          //           SizedBox(width: 5),
                          //           Text(
                          //             homeProvider.formattedSelectedDay,
                          //             style: TextStyle(
                          //               fontSize: 15,
                          //             ),
                          //             overflow: TextOverflow.ellipsis,
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // SizedBox(width: 16.0),
                          // SizedBox(
                          //   width: 150,
                          //   child: InkWell(
                          //     onTap: () {
                          //       homeProvider.selectWeek(context);
                          //     },
                          //     child: Container(
                          //       padding:
                          //           const EdgeInsets.symmetric(vertical: 12),
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(30),
                          //         color: whiteFFFF,
                          //         border: Border.all(color: grey9B9B),
                          //       ),
                          //       child: Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Icon(
                          //             Icons.date_range,
                          //             size: 24,
                          //           ),
                          //           SizedBox(width: 5),
                          //           Text(
                          //             homeProvider.formattedSelectedWeek,
                          //             style: TextStyle(fontSize: 15),
                          //             overflow: TextOverflow.ellipsis,
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // SizedBox(width: 16.0),
                          // // Expanded(flex: 3, child: SizedBox()),
                          // SizedBox(
                          //   width: 150,
                          //   child: InkWell(
                          //     onTap: () {
                          //       homeProvider.selectMonth(context);
                          //     },
                          //     child: Container(
                          //       padding:
                          //           const EdgeInsets.symmetric(vertical: 12),
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(30),
                          //         color: Colors
                          //             .white, // Replace with your actual color
                          //         border: Border.all(
                          //             color: Colors
                          //                 .grey), // Replace with your actual color
                          //       ),
                          //       child: Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Icon(
                          //             Icons.calendar_month_outlined,
                          //             size: 24,
                          //           ),
                          //           SizedBox(width: 5),
                          //           Text(
                          //             homeProvider.formattedSelectedMonth,
                          //             style: TextStyle(
                          //               fontSize: 15,
                          //             ),
                          //             overflow: TextOverflow.ellipsis,
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          // ),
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
                  child: InkWell(
                    onTap: () {
                      homeProvider.clearStaffFilters();
                      homeProvider.fetchCustomerCareStaff();
                    },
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
                ),
              ],
            ),
          ],
        ),
        SizedBox(
          height: 30,
        ),
        Consumer<HomeScreenProvider>(
          builder: (context, homeProvider, _) {
            return Row(
              children: [
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Total Calls',
                  count: homeProvider.totalCallsCount,
                )),
                sizedBoxWT15,
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Ticket Handled',
                  count: homeProvider.ticketHandledCount,
                )),
                sizedBoxWT15,
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Total Staffs',
                  count: homeProvider.totalStaffsCount,
                )),
                sizedBoxWT15,
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Active Staffs',
                  count: homeProvider.activeStaffsCount,
                )),
                sizedBoxWT15,
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Staffs on Vacation',
                  count: homeProvider.vacationStaffsCount,
                )),
                sizedBoxWT15,
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Staffs on Leave',
                  count: homeProvider.leaveStaffsCount,
                )),
              ],
            );
          },
        ),
            sizedBoxWT15,

        SizedBox(
          height: 30,
        ),
        Flexible(
          fit: FlexFit.tight,
          child: Consumer<HomeScreenProvider>(
            builder: (context, homeProvider, _) {
              if (homeProvider.isLoadingStaff) {
                return const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(blue3F9D),
                  ),
                );
              }

              if (homeProvider.filteredStaffList.isEmpty) {
                return const Center(
                  child: Text(
                    'No staff found',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }

              final headings = [
                "SL.No",
                "Name",
                "Employee Id",
                "Username",
                "Customer Care Type",
                "Mobile Number",
                "Whatsapp Number",
                "Emirates Id",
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

              // Convert staff data to row data format
              final rowData = homeProvider.filteredStaffList.asMap().entries.map((entry) {
                final index = entry.key;
                final staff = entry.value;
                return [
                  "${index + 1}",
                  staff.name,
                  staff.employeeId,
                  staff.username,
                  staff.customerCareType == "telephone"
                      ? "Telephone"
                      : staff.customerCareType == "wati"
                          ? "Wati"
                          : staff.customerCareType == "both"
                              ? "Both"
                              : "N/A",
                  staff.mobileNumber,
                  staff.whatsappNumber,
                  staff.emiratesId,
                  "${staff.ticketHandled}",
                  "${staff.resolved}",
                  "${staff.pending}",
                  staff.supportType.contains("Call") ? "8(Hr)" : "0(Hr)",
                  staff.supportType.contains("Whatsapp") ? "8(Hr)" : "0(Hr)",
                  staff.hoursLogged,
                  staff.status,
                  "Change Roll Data",
                  "Edit Profile Data"
                ];
              }).toList();

                final List<TableRow> dataRows = [];
                for (int index = 0; index < rowData.length; index++) {
                  final staff = homeProvider.filteredStaffList[index];
                  dataRows.add(
                    _buildTableRow(
                      context,
                      rowData[index],
                      isHeading: false,
                      isOddRow: index % 2 == 1,
                      staffImageBytes: staff.imageBytes,
                      staffDocId: staff.docId,
                    ),
                  );
                }
                log('homeProvider.isLoadingMore${homeProvider.isLoadingMore}');

                return SingleChildScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Table(
                      border: const TableBorder.symmetric(
                        inside: BorderSide(color: Colors.transparent, width: 1),
                      ),
                      columnWidths: {
                        for (int i = 0; i < headings.length; i++)
                          i: const FixedColumnWidth(170),
                      },
                      children: [
                        _buildTableRow(context, headings, isHeading: true),
                        ...dataRows, // Data rows
                        if (homeProvider.isLoadingMore)
                          TableRow(
                            children: [
                               TableCell(
                                child: Padding(
                                  padding:  EdgeInsets.symmetric(vertical: 16.0),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation<Color>(blue3F9D),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          "Loading...",
                                          style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              for (int i = 1; i < headings.length; i++)
                                const TableCell(child: SizedBox.shrink()),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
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
  Uint8List? staffImageBytes,
  String? staffDocId,
}) {
  return TableRow(
    decoration: BoxDecoration(
      color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
    ),
    children: cells.asMap().entries.map((entry) {
      final cellIndex = entry.key;
      final cell = entry.value;
      Widget content;
           cell == "Active"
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
                                      : cell == "Edit Profile Data"
                                          ? content = InkWell(
                                              onTap: () {
                                                final homeProvider = Provider.of<HomeScreenProvider>(context, listen: false);
                                                final staff = homeProvider.filteredStaffList.firstWhere((s) => s.docId == staffDocId);
                                                showDialog(
                                                  context: context,
                                                  builder: (context) =>
                                                      EditProfileDialog(staff: staff),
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
                                                     final homeProvider = Provider.of<HomeScreenProvider>(context, listen: false);
                                                     final staff = homeProvider.filteredStaffList.firstWhere((s) => s.docId == staffDocId);
                                                     showDialog(
                                                       context: context,
                                                       builder: (context) =>
                                                           ChangeRollDialog(
                                                             staffDocId: staffDocId ?? "",
                                                             currentRole: staff.customerCareType,
                                                           ),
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
                                                          'assets/web/icons/change_circle.png',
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
                                                  child: (!isHeading && (cellIndex == 1 || cellIndex == 3))
                                                      ? SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: Text(
                                                            cell,
                                                            textAlign: TextAlign.center,
                                                            softWrap: false,
                                                            style: GoogleFonts.poppins(
                                                              fontWeight: wt500,
                                                              fontSize: font12,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                        )
                                                      : Text(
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
