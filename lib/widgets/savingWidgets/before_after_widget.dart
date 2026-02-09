import 'package:flutter/material.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';

class BeforeAfterWidget extends StatelessWidget {
  final String time;
  final String text1;
  final double number1;
  final String text2;
  final double number2;

  const BeforeAfterWidget({
    super.key,
    required this.time,
    required this.text1,
    required this.number1,
    required this.text2,
    required this.number2,
  });

  @override
  Widget build(BuildContext context) {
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
          Text("$time Boligkøb", style: AppTextStyles.pageTitle),

          const SizedBox(height: AppSizes.spacing),

          /// First row
          Row(
            children: [
              Expanded(child: Text(text1, style: AppTextStyles.pText)),
              Text("$number1 kr.", style: AppTextStyles.pText),
            ],
          ),

          if (time == "Før")
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Row(
                children: [
                  Expanded(child: Text(text2, style: AppTextStyles.pText)),
                  Text("$number2 kr.", style: AppTextStyles.pText),
                ],
              ),
            ),

          const SizedBox(height: AppSizes.spacingInside),

          /// Second row
          Row(
            children: [
              Expanded(child: Text("Budget", style: AppTextStyles.pText)),
              Text(
                time == "Efter" ? "17500 kr." : "12000 kr.",
                style: AppTextStyles.pText,
              ),
            ],
          ),
          if (time == "Efter")
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Row(
                children: [
                  Expanded(child: Text(text2, style: AppTextStyles.pText)),
                  Text("$number2 kr.", style: AppTextStyles.pText),
                ],
              ),
            ),

          const SizedBox(height: AppSizes.spacingInside),

          /// -----------------------------
          /// INFO DROPDOWNS
          /// -----------------------------
          _buildInfoTile(
            title: "Detaljer",
            text:
                "Rådighedsbeløb er det beløb, du har tilbage hver måned, "
                "når alle faste udgifter som husleje, lån og regninger "
                "er betalt. Jo højere beløb, jo større økonomisk frihed.",
          ),
        ],
      ),
    );
  }

  /// -----------------------------
  /// Reusable dropdown widget
  /// -----------------------------
  Widget _buildInfoTile({required String title, required String text}) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lightColor),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 12),

        title: Text(
          title,
          style: AppTextStyles.sectionTitle.copyWith(fontSize: 16),
        ),

        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Text(text, style: AppTextStyles.pText),
          ),
        ],
      ),
    );
  }
}
