import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../controllers/admin_controllers.dart';

/// Read-only or editable Job Role dropdown backed by [AdminProvider.jobRollModelList].
class StaffJobRoleDropdown extends StatelessWidget {
  final ValueChanged<String?>? onChanged;
  final Widget? icon;

  const StaffJobRoleDropdown({
    super.key,
    this.onChanged,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, adminProvider, child) {
        final List<String> roleTitles = [];
        final Set<String> seen = {};
        final Iterable<String> rawTitles =
            adminProvider.jobRollModelList.isNotEmpty
                ? adminProvider.jobRollModelList.map((role) => role.jobRollTitle)
                : adminProvider.jobRoles;
        for (final rawTitle in rawTitles) {
          final title = rawTitle.trim();
          if (title.isNotEmpty && seen.add(title.toLowerCase())) {
            roleTitles.add(title);
          }
        }

        final String rawSelected = adminProvider.selectedJobRole.trim();
        String? resolvedValue;
        if (rawSelected.isNotEmpty) {
          final matchIndex = roleTitles.indexWhere(
            (title) => title.toLowerCase() == rawSelected.toLowerCase(),
          );
          if (matchIndex != -1) {
            resolvedValue = roleTitles[matchIndex];
          } else {
            // Keep the staff's current role visible even if it's not yet in JOBROLLS.
            roleTitles.insert(0, rawSelected);
            resolvedValue = rawSelected;
          }
        }

        return DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            dropdownColor: Colors.white,
            value: resolvedValue,
            hint: const Text(
              "Select JobRole",
              style: TextStyle(color: Colors.black),
            ),
            icon: icon,
            items: roleTitles.map((title) {
              return DropdownMenuItem<String>(
                value: title,
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        );
      },
    );
  }
}
