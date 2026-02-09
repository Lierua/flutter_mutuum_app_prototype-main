import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/utilities/nav_button_second.dart';
import 'package:flutter_prototype/widgets/utilities/navigation_provider.dart';

class CalculatorWidget extends StatelessWidget {
  final VoidCallback? onNext;

  const CalculatorWidget({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();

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
          Text("Låneberegner", style: AppTextStyles.pageTitle),

          const SizedBox(height: AppSizes.spacingInside),

          Text(
            "Med vores låneberegner kan du nemt indhente lånetilbud",
            style: AppTextStyles.pText,
          ),

          const SizedBox(height: AppSizes.spacing * 1.5),

          NavButtonSecond(label: "Indhent lånetilbud", onPressed: onNext),
        ],
      ),
    );
  }
}
