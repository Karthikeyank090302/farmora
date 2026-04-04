import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final String delta;
  final bool? deltaUp; // true=up, false=down, null=neutral

  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.delta,
    required this.deltaUp,
  });

  @override
  Widget build(BuildContext context) {
    Color deltaColor;
    IconData? deltaIcon;

    if (deltaUp == true) {
      deltaColor = AppColors.success;
      deltaIcon = Icons.arrow_upward_rounded;
    } else if (deltaUp == false) {
      deltaColor = AppColors.error;
      deltaIcon = Icons.arrow_downward_rounded;
    } else {
      deltaColor = AppColors.textSecondary;
      deltaIcon = null;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5)),
          const SizedBox(height: 6),
          Row(
            children: [
              if (deltaIcon != null) ...[
                Icon(deltaIcon, size: 11, color: deltaColor),
                const SizedBox(width: 2),
              ],
              Expanded(
                child: Text(delta,
                    style: TextStyle(fontSize: 11, color: deltaColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
