import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../Constants/myColors.dart';
import '../../../Modules/Salesman/controllers/salesManProvider.dart';

class CalendarTextfield_MarckVacationToDate extends StatelessWidget {
  const CalendarTextfield_MarckVacationToDate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, provider, child) {
        return TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: provider.vacationToDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationToDate!)
                : 'Select To Date',
          ),
          onTap: () async {
            if (provider.vacationFromDate == null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('Please select from date first'),
                backgroundColor: Colors.red,
              ));
              return;
            }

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
              initialDate: provider.vacationFromDate!.add(Duration(days: 1)),
              firstDate: provider.vacationFromDate!.add(Duration(days: 1)),
              lastDate: provider.vacationFromDate!.add(Duration(days: 365)),
            );
            if (picked != null) {
              provider.setVacationToDate(picked);
            }
          },
        );
      },
    );
  }
}
