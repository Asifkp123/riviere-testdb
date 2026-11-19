import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


class FleetManagerHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool showDivider;
  final VoidCallback? onRefresh;
  final bool isRefreshing;
  final VoidCallback? onExportExcel;
  final bool isExporting;

  const FleetManagerHeaderWidget({
    super.key,
    this.title = "Dashboard",
    this.subtitle = "View all routes and track their checklist progress.",
    this.showDivider = true,
    this.onRefresh,
    this.isRefreshing = false,
    this.onExportExcel,
    this.isExporting = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text_Widget(
                    text: title,
                    fontSize: font22,
                    fontweight: wt700,
                    color: black1111,
                  ),
                  const SizedBox(height: 4),
                  Text_Widget(
                    text: subtitle,
                    fontSize: font13,
                    fontweight: wt400,
                    color: grey7070,
                  ),
                ],
              ),
            ),
            if (onRefresh != null)
              Tooltip(
                message: "Refresh dashboard data",
                child: InkWell(
                  onTap: isRefreshing ? null : onRefresh,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFFE5E7EB),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: black0000.withValues(alpha: 0.02),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        isRefreshing
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF0077D7),
                                ),
                              )
                            : const Icon(
                                Icons.refresh_rounded,
                                size: 17,
                                color: Color(0xFF374151),
                              ),
                        const SizedBox(width: 7),
                        Text(
                          "Refresh",
                          style: TextStyle(
                            fontSize: font12,
                            fontWeight: wt600,
                            color: const Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            if (onExportExcel != null) ...[
              const SizedBox(width: 10),
              Tooltip(
                message: "Export to Excel (.xlsx)",
                child: InkWell(
                  onTap: isExporting ? null : onExportExcel,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFFE5E7EB),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: black0000.withValues(alpha: 0.02),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        isExporting
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF107569),
                                ),
                              )
                            : Image.asset(
                                "assets/icons/excel.png",
                                width: 16,
                                height: 16,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.table_view_outlined,
                                  size: 16,
                                  color: Color(0xFF107569),
                                ),
                              ),
                        const SizedBox(width: 7),
                        Text(
                          isExporting ? "Exporting..." : "Export to Excel",
                          style: TextStyle(
                            fontSize: font12,
                            fontWeight: wt600,
                            color: const Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        if (showDivider) ...[
          const SizedBox(height: 18),
          const Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFFE5E7EB),
          ),
        ],
      ],
    );
  }
}
