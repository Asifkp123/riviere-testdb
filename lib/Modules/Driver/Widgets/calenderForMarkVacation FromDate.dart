import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/fontSize.dart';
import '../../../Modules/Salesman/controllers/salesManProvider.dart';

class CalendarTextfield_MarckVacationFromeDate extends StatelessWidget {
  const CalendarTextfield_MarckVacationFromeDate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("asdfasdf");
    return Consumer<SalesManProvider>(
      builder: (context, provider, child) {
        return TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: provider.vacationFromDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationFromDate!)
                : 'Select From Date',
          ),
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
                builder: (BuildContext context, Widget? child) {
                  return Theme(
                    data: ThemeData.light().copyWith(
                      primaryColor: blue3F9D,
                      colorScheme: const ColorScheme.light(primary: blue3F9D),
                      buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
                    ),
                    child: child!,
                  );
                },
                initialDate: DateTime.now().add(Duration(days: 1)), // Set to tomorrow
                firstDate: DateTime.now().add(Duration(days: 1)),
              lastDate: DateTime.now().add(Duration(days: 365)),
            );
            if (picked != null) {
              provider.setVacationFromDate(picked);
            }
          },
        );
      },
    );
  }
}
