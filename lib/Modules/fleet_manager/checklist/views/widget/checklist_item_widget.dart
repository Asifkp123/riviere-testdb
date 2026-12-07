import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Constants/myColors.dart';

class ChecklistItemWidget extends StatefulWidget {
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
  State<ChecklistItemWidget> createState() => _ChecklistItemWidgetState();
}

class _ChecklistItemWidgetState extends State<ChecklistItemWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.isSelected
        ? const Color(0xFFEBF4FC)
        : _isHovered
            ? const Color(0xFFF3F8FE)
            : whiteFFFF;

    final borderColor = widget.isSelected
        ? (_isHovered ? const Color(0xFF93C5FD) : const Color(0xFFBFDBFE))
        : (_isHovered ? const Color(0xFF93C5FD) : const Color(0xFFF3F4F6));

    final chevronColor = widget.isSelected
        ? const Color(0xFF0077D7)
        : (_isHovered ? const Color(0xFF0077D7) : const Color(0xFFD1D5DB));

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            children: [
              if (widget.dragIndex != null)
                ReorderableDragStartListener(
                  index: widget.dragIndex!,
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
                  widget.icon,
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
                      text: widget.title,
                      fontSize: font13,
                      fontweight: wt600,
                      color: black1111,
                    ),
                    const SizedBox(height: 3),
                    Text_Widget(
                      text: widget.description,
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
                color: chevronColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool get _hasValidFrequency {
    final trimmed = widget.inspectionFrequency.trim();
    return trimmed.isNotEmpty &&
        trimmed.toLowerCase() != 'not found plz edit';
  }

  Widget _buildFrequencyBadge() {
    final normalized = widget.inspectionFrequency.trim();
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
