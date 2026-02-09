import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/utilities/nav_button_second.dart';
import 'package:flutter_prototype/widgets/utilities/navigation_provider.dart';

class AccountLoanWidget extends StatelessWidget {
  const AccountLoanWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();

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
          Text("Konto ----", style: AppTextStyles.pageTitle),

          SizedBox(height: AppSizes.spacingInside),
          Text(
            "Du har på denne konto et lån på",
            style: AppTextStyles.pText.copyWith(),
          ),
          Text(
            "-2.500.000 kr.",
            style: AppTextStyles.pageTitle.copyWith(fontSize: 40),
          ),

          // Only show if NOT on borrow tab
          if (nav.index != 1)
            Column(
              children: [
                SizedBox(height: AppSizes.spacing),
                NavButtonSecond(
                  label: "Gå til lån",
                  icon: Icons.monetization_on,
                  onPressed: () {
                    context.read<NavigationProvider>().setIndex(1);
                  },
                ),
              ],
            ),
        ],
      ),
    );
  }
}
