import 'package:flutter/material.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/utilities/circle_chart.dart';
import 'package:flutter_prototype/widgets/utilities/nav_button_second.dart';
import 'package:flutter_prototype/widgets/utilities/navigation_provider.dart';
import 'package:provider/provider.dart';

class SavingWidget extends StatefulWidget {
  final String? page;

  const SavingWidget({super.key, this.page});

  @override
  State<SavingWidget> createState() => _SavingWidgetState();
}

class _SavingWidgetState extends State<SavingWidget> {
  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();

    // Chart value (0.0 → 1.0)
    final double progressValue = 0.72;

    // Calculate color (NO setState)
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
          /// Title
          Text("Opsparingsplan", style: AppTextStyles.pageTitle),

          const SizedBox(height: AppSizes.spacingInside),

          SizedBox(
            width: 220,
            child: Text("Sat købs beløb", style: AppTextStyles.pText),
          ),

          Text("1.200.000 kr.", style: AppTextStyles.pageTitle),

          SizedBox(height: AppSizes.spacing * 1.5),

          /// Main Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LEFT SECTION
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 160,
                      child: Text(
                        "Total Udbetaling til Indskud:",
                        style: AppTextStyles.sectionTitle,
                      ),
                    ),

                    SizedBox(height: AppSizes.boxPadding * 2.5),

                    Row(
                      children: [
                        /// Status dot
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: progressColor,
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 8),

                        Text(
                          "72.000 / 100.000 kr",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.lightColor.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// RIGHT SECTION – CIRCLE
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 130,
                    height: 130,
                    child: CustomPaint(
                      painter: CircleProgressPainter(
                        progress: progressValue,
                        color: progressColor,
                        strokeWidth: 12,
                      ),
                    ),
                  ),

                  Text(
                    "${(progressValue * 100).round()}%",
                    style: AppTextStyles.sectionTitle,
                  ),
                ],
              ),
            ],
          ),

          /// Button OR Icon (based on page)
          if (widget.page != "savings")
            Column(
              children: [
                const SizedBox(height: AppSizes.spacing),

                NavButtonSecond(
                  label: "Opsparingsplan",
                  icon: Icons.balance,
                  onPressed: () {
                    context.read<NavigationProvider>().setIndex(2);
                  },
                ),
              ],
            ),

          if (widget.page == "savings")
            Column(
              children: [
                SizedBox(height: AppSizes.spacing),

                Center(
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: const BoxDecoration(
                      color: AppColors.primeColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.balance,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
