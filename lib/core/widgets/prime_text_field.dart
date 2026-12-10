import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Label above a filled, rounded field, matching the design's auth screens.
class PrimeTextField extends StatelessWidget {
  const PrimeTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.obscure = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffix,
    this.errorText,
    this.onChanged,
    this.textInputAction,
    this.autofillHints,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final bool obscure;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final Widget? suffix;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppText.monoLabel.copyWith(color: p.textMuted, fontSize: 10),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          onChanged: onChanged,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          style: AppText.body.copyWith(color: p.textPrimary),
          cursorColor: p.primary,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: p.surfaceContainer,
            hintText: hint,
            hintStyle: AppText.body.copyWith(color: p.textMuted),
            prefixIcon: prefixIcon == null
                ? null
                : Icon(prefixIcon, size: 18, color: p.textMuted),
            suffixIcon: suffix,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: Insets.md,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Radii.md),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Radii.md),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Radii.md),
              borderSide: BorderSide(color: p.primary, width: 1.4),
            ),
            errorText: errorText,
            errorStyle: AppText.bodySm.copyWith(color: p.danger),
          ),
        ),
      ],
    );
  }
}
