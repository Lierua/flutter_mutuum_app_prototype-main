import 'package:flutter/material.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/utilities/circle_chart.dart';

class ScoreBoxWidget extends StatefulWidget {
  final String section;
  final double score;
  final String infobox;

  const ScoreBoxWidget({
    super.key,
    required this.section,
    required this.score,
    required this.infobox,
  });

  @override
  State<ScoreBoxWidget> createState() => _ScoreBoxWidgetState();
}

class _ScoreBoxWidgetState extends State<ScoreBoxWidget> {
  @override
  Widget build(BuildContext context) {
    // Chart variable
    final double progressValue = widget.score;

    // Calculate color (no setState)
    final percent = progressValue;

    Color progressColor;

    if (percent < 33) {
      progressColor = AppColors.negativeColor;
    } else if (percent < 66) {
      progressColor = AppColors.neutralColor;
    } else {
      progressColor = AppColors.positiveColor;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.boxPadding),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [AppShadows.dark],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          Text(widget.section, style: AppTextStyles.pageTitle),

          const SizedBox(height: AppSizes.spacingInside),

          /// CONTENT ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LEFT SECTION (TEXT)
              Expanded(
                child: SizedBox(
                  width: 160,
                  child: Text(widget.infobox, style: AppTextStyles.pText),
                ),
              ),

              const SizedBox(width: 16),

              /// RIGHT SECTION (CHART)
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 130,
                    height: 130,
                    child: CustomPaint(
                      painter: CircleProgressPainter(
                        progress: progressValue / 100, // if 0–100 scale
                        color: progressColor,
                        strokeWidth: 12,
                      ),
                    ),
                  ),

                  Text(
                    "${progressValue.round()}%",
                    style: AppTextStyles.sectionTitle,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
