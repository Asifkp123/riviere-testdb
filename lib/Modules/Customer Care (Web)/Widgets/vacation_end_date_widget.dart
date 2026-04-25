import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../Constants/myColors.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class VacationEndDateWidget extends StatelessWidget {
  const VacationEndDateWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            suffixIcon: const Icon(
              Icons.calendar_month,
              color: blue3F9D,
              size: 21,
            ),
            border: InputBorder.none,
            hintText: provider.vacationToDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationToDate!)
                : 'To Date *',
            hintStyle: TextStyle(
              color: provider.vacationToDate == null ? Colors.red : null,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(14),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          validator: (value) {
            if (provider.vacationToDate == null) {
              return 'Please select an end date';
            }
            if (provider.vacationFromDate != null &&
                provider.vacationToDate != null &&
                provider.vacationToDate!.isBefore(provider.vacationFromDate!)) {
              return 'End date cannot be before start date';
            }
            return null;
          },
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: provider.vacationFromDate ?? DateTime.now(),
              firstDate: provider.vacationFromDate ?? DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 365)),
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
