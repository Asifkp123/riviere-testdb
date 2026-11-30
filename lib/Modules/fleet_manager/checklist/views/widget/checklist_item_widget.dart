import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Constants/myColors.dart';

class ChecklistItemWidget extends StatelessWidget {
  final String title;
  final String description;
  final String inspectionFrequency;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final int? dragIndex;

  const ChecklistItemWidget({
    super.key,
    required this.title,
    required this.description,
    this.inspectionFrequency = 'not found plz edit',
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.dragIndex,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFEBF4FC) : whiteFFFF,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                isSelected ? const Color(0xFFBFDBFE) : const Color(0xFFF3F4F6),
          ),
        ),
        child: Row(
          children: [
            if (dragIndex != null)
              ReorderableDragStartListener(
                index: dragIndex!,
                child: MouseRegion(
                  cursor: SystemMouseCursors.grab,
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 2,
                      vertical: 4,
                    ),
                    child: const Icon(
                      Icons.drag_indicator,
                      size: 18,
                      color: Color(0xFFD1D5DB),
                    ),
                  ),
                ),
              )
            else
              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 2,
                  vertical: 4,
                ),
                child: Icon(
                  Icons.drag_indicator,
                  size: 18,
                  color: Color(0xFFD1D5DB),
                ),
              ),
            const SizedBox(width: 10),
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEDE9FE),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF6366F1),
                size: 18,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: title,
                    fontSize: font13,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  const SizedBox(height: 3),
                  Text_Widget(
                    text: description,
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey7070,
                  ),
                ],
              ),
            ),
            if (_hasValidFrequency) ...[
              const SizedBox(width: 10),
              _buildFrequencyBadge(),
            ],
            const SizedBox(width: 6),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: isSelected
                  ? const Color(0xFF0077D7)
                  : const Color(0xFFD1D5DB),
            ),
          ],
        ),
      ),
    );
  }

  bool get _hasValidFrequency {
    final trimmed = inspectionFrequency.trim();
    return trimmed.isNotEmpty &&
        trimmed.toLowerCase() != 'not found plz edit';
  }

  Widget _buildFrequencyBadge() {
    final normalized = inspectionFrequency.trim();
    Color textColor;
    switch (normalized.toLowerCase()) {
      case 'daily':
        textColor = const Color(0xFF000000);
        break;
      case 'weekly':
        textColor = const Color(0xFF795548);
        break;
      case 'monthly':
        textColor = const Color(0xFF1E3A8A);
        break;
      default:
        textColor = const Color(0xFF334155);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(
        normalized,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}
