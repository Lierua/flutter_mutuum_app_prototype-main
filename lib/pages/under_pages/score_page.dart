import 'package:flutter/material.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/homeWidgets/score_widget.dart';
import 'package:flutter_prototype/widgets/scoreWidgets/score_box_widget.dart';

class ScorePage extends StatelessWidget {
  const ScorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.topColor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 32),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: ListView(
        children: [
          /// Top section (Score widget)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.bodyPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ScoreWidget(page: "score"),

                SizedBox(height: AppSizes.spacing * 2),
              ],
            ),
          ),

          /// Bottom section (Score boxes)
          Container(
            color: AppColors.primeColor,
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SizedBox(height: AppSizes.spacingInside),

                Text(
                  "Dine Detaljer",
                  style: TextStyle(
                    fontSize: 45,
                    fontWeight: FontWeight.w500,
                    color: AppColors.topColor,
                    height: 1.1,
                  ),
                ),

                SizedBox(height: AppSizes.spacing),

                ScoreBoxWidget(
                  section: "Rådighedsbeløb",
                  score: 55,
                  infobox:
                      "Rådighedsbeløb repræsenterer dit månedlige disponible beløb efter udgifter.",
                ),

                SizedBox(height: AppSizes.spacing),

                ScoreBoxWidget(
                  section: "Formue og Gæld",
                  score: 38,
                  infobox:
                      "Formue repræsenterer din samlede økonomiske status. Positive værdier indikerer formue, negative værdier indikerer gæld.",
                ),

                SizedBox(height: AppSizes.spacing),

                ScoreBoxWidget(
                  section: "Indkomststabilitet",
                  score: 77,
                  infobox:
                      "Indkomststabilitet måler konsistensen af din månedlige indkomst. Højere score betyder mere stabil indkomst.",
                ),

                SizedBox(height: AppSizes.spacing),

                ScoreBoxWidget(
                  section: "Opsparing",
                  score: 30,
                  infobox:
                      "Opsparing repræsenterer din månedlige nettoindkomst efter alle udgifter.",
                ),

                SizedBox(height: AppSizes.spacing),

                ScoreBoxWidget(
                  section: "Overtræk",
                  score: 44,
                  infobox:
                      "Overtræk repræsenterer din evne til at undgå overtræk. Højere score betyder færre overtræk.",
                ),

                SizedBox(height: AppSizes.spacing),

                ScoreBoxWidget(
                  section: "Gældsfaktor",
                  score: 65,
                  infobox:
                      "Gældsfaktor repræsenterer din årlige indkomst 4 gange minus din gæld",
                ),

                SizedBox(height: AppSizes.spacing),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
