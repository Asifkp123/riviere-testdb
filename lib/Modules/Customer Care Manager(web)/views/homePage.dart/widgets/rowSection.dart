
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

class RowSection extends StatelessWidget {
  const RowSection(
      {super.key,
      required this.agentName,
      required this.totalCount,
      required this.resolvedCount,
      required this.pendingCount,
      required this.ticketRaisedCount,
      required this.phoneOrderCount,
      required this.locationShiftedCount,
      required this.onVacationCount,
      required this.splitAccountCount,
      required this.otherCount,
      required this.newCustomerCount});
  final String agentName;
  final int totalCount;
  final int resolvedCount;
  final int pendingCount;
  final int ticketRaisedCount;
  final int phoneOrderCount;
  final int locationShiftedCount;
  final int onVacationCount;
  final int splitAccountCount;
  final int otherCount;
  final int newCustomerCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 2, child: Text(agentName)),
        Expanded(
          flex: 8,
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3),
                  color: Color.fromRGBO(59, 130, 246, 0.3),
                  child: Center(
                    child: Text(ticketRaisedCount.toString(),
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3),
                  color: Color.fromRGBO(34, 197, 94, 0.3),
                  child: Center(
                    child: Text(phoneOrderCount.toString(),
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3),
                  color: Color.fromRGBO(239, 68, 68, 0.3),
                  child: Center(
                    child: Text(locationShiftedCount.toString(),
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3),
                  color: Color.fromRGBO(249, 115, 22, 0.3),
                  child: Center(
                    child: Text(onVacationCount.toString(),
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3),
                  color: Color.fromRGBO(234, 179, 8, 0.3),
                  child: Center(
                    child: Text(splitAccountCount.toString(),
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3),
                  color: Color.fromRGBO(255, 148, 122, 0.3),
                  child: Center(
                    child: Text(otherCount.toString(),
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 3),
                  color: Color.fromRGBO(142, 36, 255, 0.3),
                  child: Center(
                    child: Text(newCustomerCount.toString(),
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ],
          ),
        ),
        sizedBoxWT15,
        Expanded(
          flex: 1,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 3),
            color: Color.fromRGBO(44, 63, 157, 1),
            child: Center(
              child: Text(
                totalCount.toString(),
                style: TextStyle(
                    fontSize: 12.5,
                    color: whiteFFFF,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        sizedBoxWT15,
        Expanded(
          flex: 1,
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: 3,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF00CF75),
                  Color(0xFF00BC5E),
                  Color(0xFF009E2D),
                ],
                stops: [0.0, 0.525, 1.0],
              ),
            ),
            child: Center(
              child: Text(
                resolvedCount.toString(),
                style: TextStyle(
                    fontSize: 12.5,
                    color: whiteFFFF,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        sizedBoxWT15,
        Expanded(
          flex: 1,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 3),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF8BA00),
                  Color(0xFFF6A900),
                  Color(0xFFF29200),
                ],
                stops: [0.0, 0.525, 1.0],
              ),
            ),
            child: Center(
              child: Text(
                pendingCount.toString(),
                style: TextStyle(
                    fontSize: 12.5,
                    color: whiteFFFF,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
