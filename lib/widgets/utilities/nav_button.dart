import 'package:flutter/material.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';

class NavButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  final bool submit;
  final GlobalKey<FormState>? formKey;

  const NavButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.submit = false,
    this.formKey,
  });

  void _handleTap(BuildContext context) {
    if (submit) {
      final isValid = formKey?.currentState?.validate() ?? true;
      if (!isValid) return;
    }

    onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null;

    return Center(
      child: GestureDetector(
        onTap: isDisabled ? null : () => _handleTap(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 75),

          decoration: BoxDecoration(
            // Background
            color: isDisabled ? Colors.transparent : AppColors.primeColor,

            borderRadius: BorderRadius.circular(2),

            // Border (only when disabled)
            border: isDisabled
                ? Border.all(color: AppColors.lightColor, width: 2)
                : null,

            // Shadow (only when enabled)
            boxShadow: isDisabled
                ? []
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),

          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  color: isDisabled
                      ? AppColors.lightColor
                      : AppColors.whiteColor,
                ),
                const SizedBox(width: 8),
              ],

              Text(
                label,
                style: TextStyle(
                  color: isDisabled
                      ? AppColors.lightColor
                      : AppColors.whiteColor,
                  fontSize: AppSizes.h3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
