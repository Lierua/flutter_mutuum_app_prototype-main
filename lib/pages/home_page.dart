import 'package:flutter/material.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/homeWidgets/borrow_widget.dart';
import 'package:flutter_prototype/widgets/homeWidgets/saving_widget.dart';
import 'package:flutter_prototype/widgets/homeWidgets/score_widget.dart';
import 'package:flutter_prototype/widgets/utilities/nav_button_third.dart';
import 'package:flutter_prototype/widgets/utilities/navigation_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      body: ListView(
        children: [
          Container(
            color: AppColors.primeColor, // background color
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.bodyPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSizes.spacing * 9),

                  Text(
                    "Hej Steve - Din score er gået op!",
                    style: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.w500,
                      color: AppColors.topColor,
                      height: 1.1,
                    ),
                  ),

                  SizedBox(height: AppSizes.spacingInside),

                  Text(
                    "Din score er gået op med 10% siden sidste månede",
                    style: AppTextStyles.pText.copyWith(
                      color: AppColors.topColor,
                    ),
                  ),
                  SizedBox(height: AppSizes.spacing),

                  NavButtonThird(
                    label: "Opsparingsplan",
                    onPressed: () {
                      context.read<NavigationProvider>().setIndex(3);
                    },
                  ),
                  SizedBox(height: AppSizes.spacing),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(AppSizes.bodyPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppSizes.spacingInside),

                const BorrowWidget(),

                SizedBox(height: AppSizes.spacing),

                const SavingWidget(),

                SizedBox(height: AppSizes.spacing),

                const ScoreWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
