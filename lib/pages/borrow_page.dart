import 'package:flutter/material.dart';
import 'package:flutter_prototype/widgets/borrowWidgets/account_loan_widget.dart';
import 'package:flutter_prototype/widgets/borrowWidgets/calculator_widget.dart';
import 'package:provider/provider.dart';

import '../theme/app-theme-variables.dart';

import '../widgets/homeWidgets/borrow_widget.dart';

import '../widgets/borrowWidgets/borrowSteps/borrow_step1.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step2.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step3.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step4.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step5.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step6.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step7.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step8.dart';
import '../widgets/borrowWidgets/borrowSteps/borrow_step9.dart';
import '../widgets/utilities/progress_bar.dart';

import 'data_page.dart';

class BorrowPage extends StatefulWidget {
  const BorrowPage({super.key});

  @override
  State<BorrowPage> createState() => _BorrowPageState();
}

class _BorrowPageState extends State<BorrowPage> {
  final PageController _pageController = PageController();

  int _currentStep = 0;

  final int totalSteps = 9;

  // --------------------------------------------------
  // NEXT STEP (Forward navigation with skips)
  // --------------------------------------------------
  void _nextStep(int currentStep, BorrowData data) {
    data.debugBorrow();

    // Skip: bil / andet → step 7
    if (currentStep == 2 &&
        (data.borrowFor == "bil" || data.borrowFor == "andet")) {
      _pageController.animateToPage(
        7,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }

    // Skip: knownAddress = nej → step 6
    if (currentStep == 4 && data.knownAddress == "nej") {
      _pageController.animateToPage(
        6,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }

    // Skip: bolig + ja → step 7
    if (currentStep == 5 && data.knownAddress == "ja") {
      _pageController.animateToPage(
        7,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }

    // Normal next
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // --------------------------------------------------
  // PREVIOUS STEP (Back navigation with jumps)
  // --------------------------------------------------
  void _prevStep(BorrowData data) {
    // Reverse: bil / andet → back to step 2
    if (_currentStep == 7 &&
        (data.borrowFor == "bil" || data.borrowFor == "andet")) {
      _pageController.animateToPage(
        2,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      return;
    }

    // Reverse: knownAddress = nej → back to step 4
    if (_currentStep == 6 && data.knownAddress == "nej") {
      _pageController.animateToPage(
        4,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      return;
    }

    // Reverse: bolig + ja → back to step 5
    if (_currentStep == 7 &&
        data.borrowFor == "bolig" &&
        data.knownAddress == "ja") {
      _pageController.animateToPage(
        5,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      return;
    }

    // Normal back
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildAnimatedPage(Widget child, int index) {
    final isActive = _currentStep == index;

    return AnimatedScale(
      scale: isActive ? 1.0 : 0.96,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,

      child: AnimatedOpacity(
        opacity: isActive ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,

        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = context.watch<BorrowData>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.topColor,

      // --------------------------------------------------
      // APP BAR
      // --------------------------------------------------
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,

        leading: _currentStep > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back, size: 35),
                onPressed: () {
                  _prevStep(data);
                },
              )
            : null,
      ),

      // --------------------------------------------------
      // BODY
      // --------------------------------------------------
      body: Stack(
        children: [
          /// Pages (Full Screen)
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),

            onPageChanged: (i) {
              setState(() => _currentStep = i);
            },

            children: [
              // --------------------------------------------------
              // INTRO
              // --------------------------------------------------
              _buildAnimatedPage(
                ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BorrowWidget(page: "borrow"),

                          const SizedBox(height: AppSizes.spacing),

                          CalculatorWidget(onNext: () => _nextStep(1, data)),

                          const SizedBox(height: AppSizes.spacing),
                        ],
                      ),
                    ),

                    Container(
                      color: AppColors.primeColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: AppSizes.spacingInside),

                          Text(
                            "Dine Lån",
                            style: TextStyle(
                              fontSize: 45,
                              fontWeight: FontWeight.w500,
                              color: AppColors.topColor,
                              height: 1.1,
                            ),
                          ),

                          const SizedBox(height: AppSizes.spacing),

                          const AccountLoanWidget(),
                          const SizedBox(height: AppSizes.spacing),

                          const AccountLoanWidget(),

                          const SizedBox(height: AppSizes.spacing),
                        ],
                      ),
                    ),
                  ],
                ),
                0,
              ),

              _buildAnimatedPage(
                BorrowStep1(
                  withPartner: data.withPartner,
                  onBorrowChanged: data.setWithPartner,
                  onNext: data.withPartner.isEmpty
                      ? null
                      : () => _nextStep(1, data),
                ),
                1,
              ),

              _buildAnimatedPage(
                BorrowStep2(
                  borrowFor: data.borrowFor,
                  onBorrowChanged: data.setBorrowFor,
                  onNext: data.borrowFor.isEmpty
                      ? null
                      : () => _nextStep(2, data),
                ),
                2,
              ),

              _buildAnimatedPage(
                BorrowStep3(
                  housingFor: data.housingFor,
                  onBorrowChanged: data.setHousingFor,
                  onNext: data.housingFor.isEmpty
                      ? null
                      : () => _nextStep(3, data),
                ),
                3,
              ),

              _buildAnimatedPage(
                BorrowStep4(
                  knownAddress: data.knownAddress,
                  onBorrowChanged: data.setKnownAddress,
                  onNext: data.knownAddress.isEmpty
                      ? null
                      : () => _nextStep(4, data),
                ),
                4,
              ),

              _buildAnimatedPage(
                BorrowStep5(
                  address: data.address,
                  postalCode: data.postalCode,
                  country: data.country,
                  onAddressChanged: data.setAddress,
                  onPostalCodeChanged: data.setPostalCode,
                  onCountryChanged: data.setCountry,
                  onNext:
                      (data.address.isEmpty ||
                          data.postalCode.isEmpty ||
                          data.country.isEmpty)
                      ? null
                      : () => _nextStep(5, data),
                ),
                5,
              ),

              _buildAnimatedPage(
                BorrowStep6(
                  postalCode: data.postalCode,
                  onPostalCodeChanged: data.setPostalCode,
                  onNext: data.postalCode.isEmpty
                      ? null
                      : () => _nextStep(6, data),
                ),
                6,
              ),

              _buildAnimatedPage(
                BorrowStep7(
                  list: data.savings,
                  sum: data.savingsSum,
                  addSavings: data.addSavings,
                  addSavingsChanged: data.setAddSavings,
                  onToggle: data.toggleSavings,
                  onNext: () => _nextStep(7, data),
                ),
                7,
              ),

              _buildAnimatedPage(
                BorrowStep8(
                  list: data.debts,
                  debtSum: data.debtSum,
                  addDebt: data.addDebt,
                  addSavingsChanged: data.setAddDebt,
                  onToggle: data.toggleDebt,
                  onNext: () => _nextStep(8, data),
                ),
                8,
              ),

              _buildAnimatedPage(
                BorrowStep9(
                  list: data.summary,
                  onNext: () => _nextStep(9, data),
                ),
                9,
              ),
            ],
          ),

          /// Progress Bar (Overlay)
          if (_currentStep > 0)
            Positioned(
              left: 0,
              right: 0,
              bottom: 16,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ProgressBar(
                  currentStep: (_currentStep - 1).clamp(0, totalSteps - 1),
                  totalSteps: totalSteps,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
