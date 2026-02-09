import 'package:flutter/material.dart';
import 'package:flutter_prototype/widgets/utilities/nav_button_fouth.dart';
import 'package:provider/provider.dart';

import 'package:flutter_prototype/theme/app-theme-variables.dart';
import 'package:flutter_prototype/widgets/utilities/nav_button_second.dart';
import 'package:flutter_prototype/widgets/utilities/navigation_provider.dart';

class BorrowWidget extends StatelessWidget {
  final String? page;
  const BorrowWidget({super.key, this.page});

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
          Text("Låneoversigt", style: AppTextStyles.pageTitle),

          SizedBox(height: AppSizes.spacingInside),
          Text("Du kan låne op til", style: AppTextStyles.pText.copyWith()),
          Text(
            "2.500.000 kr.",
            style: AppTextStyles.pageTitle.copyWith(fontSize: 40),
          ),

          // Only show if NOT on borrow tab
          if (page != "borrow")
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
          SizedBox(height: AppSizes.spacing),

          Text(
            "Du har ikke indberettet nogen gæld",
            style: AppTextStyles.pText.copyWith(),
          ),
          SizedBox(height: AppSizes.spacingInside),
          NavButtonFouth(
            label: "Indberet gæld",
            onPressed: () {
              context.read<NavigationProvider>().setIndex(1);
            },
          ),

          if (page == "borrow")
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.primeColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.monetization_on,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
