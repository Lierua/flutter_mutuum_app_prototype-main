import 'package:flutter/material.dart';
import 'package:flutter_prototype/pages/under_pages/score_page.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/utilities/circle_chart.dart';
import 'package:flutter_prototype/widgets/utilities/nav_button_second.dart';

class ScoreWidget extends StatefulWidget {
  final String? page;

  const ScoreWidget({super.key, this.page});

  @override
  State<ScoreWidget> createState() => _ScoreWidgetState();
}

class _ScoreWidgetState extends State<ScoreWidget> {
  @override
  Widget build(BuildContext context) {
    // Chart variable
    double progressValue = 0.52;

    // Calculate color (NO setState here)
    final percent = progressValue * 100;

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
        boxShadow: [AppShadows.soft],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP SECTION
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Center(child: Text("Din score:", style: AppTextStyles.pageTitle)),
            ],
          ),

          const SizedBox(height: AppSizes.spacing),

          /// BOTTOM SECTION – CIRCLE CHART
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CustomPaint(
                    painter: CircleProgressPainter(
                      progress: 0.52,
                      color: progressColor,
                      strokeWidth: 30,
                    ),
                  ),
                ),
                Text(
                  "${(progressValue * 100).round()}%",
                  style: AppTextStyles.pageTitle,
                ),
              ],
            ),
          ),

          /// Show button only on score page
          if (widget.page != "score")
            Column(
              children: [
                const SizedBox(height: AppSizes.spacing),

                NavButtonSecond(
                  label: "Se dine detaljer",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ScorePage()),
                    );
                  },
                ),
              ],
            ),

          if (widget.page == "score")
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  const SizedBox(height: AppSizes.spacing),

                  Text(
                    "Din score er vores helheds vudering af hvor stærkst du ligger til, når det kommer til at kunne tag et lån.",
                    style: AppTextStyles.pText,
                  ),
                  const SizedBox(height: AppSizes.spacingInside),

                  Text(
                    "Nedenfor ses de kategorier der definer din score.",
                    style: AppTextStyles.pText,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
