import 'package:flutter/material.dart';
import 'package:flutter_prototype/theme/app-theme-variables.dart';

class NavButtonThird extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  final bool submit;
  final GlobalKey<FormState>? formKey;

  const NavButtonThird({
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

    return GestureDetector(
      onTap: isDisabled ? null : () => _handleTap(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 50),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(2),

          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: TextStyle(color: Colors.white, fontSize: AppSizes.h3),
            ),
          ],
        ),
      ),
    );
  }
}
