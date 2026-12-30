import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/shared/widgets/pill_halo_input_border.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Pill numeric input with external top label, trailing unit suffix, and
/// `DESIGN.md` `search-pill-focused` halo ring (`SCR-005 · Profile`).
///
/// Intentionally has no placeholder (`hintText: null`) per product decision.
class OnboardingNumericField extends StatefulWidget {
  const OnboardingNumericField({
    required this.label,
    required this.unitLabel,
    required this.controller,
    super.key,
    this.focusNode,
    this.textInputAction,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
  });

  final String label;
  final String unitLabel;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final String? errorText;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<OnboardingNumericField> createState() => _OnboardingNumericFieldState();
}

class _OnboardingNumericFieldState extends State<OnboardingNumericField> {
  FocusNode? _internalFocusNode;
  bool _hasFocus = false;

  FocusNode get _effectiveFocusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _hasFocus = _effectiveFocusNode.hasFocus;
    _effectiveFocusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant OnboardingNumericField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(
        _handleFocusChange,
      );
      if (widget.focusNode != null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _hasFocus = _effectiveFocusNode.hasFocus;
      _effectiveFocusNode.addListener(_handleFocusChange);
    }
  }

  @override
  void dispose() {
    _effectiveFocusNode.removeListener(_handleFocusChange);
    _internalFocusNode?.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    final focused = _effectiveFocusNode.hasFocus;
    if (focused != _hasFocus && mounted) {
      setState(() => _hasFocus = focused);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final haloColor = isDark ? AppColors.darkHairline : AppColors.softCloud;
    final radius = BorderRadius.circular(AppRadius.md);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppTextStyles.fieldLabel.copyWith(color: colors.onSurface),
        ),
        const SizedBox(height: AppSpacing.sm),
        TextField(
          controller: widget.controller,
          focusNode: _effectiveFocusNode,
          enabled: widget.enabled,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: widget.textInputAction,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
          ],
          autocorrect: false,
          enableSuggestions: false,
          style: AppTextStyles.bodyMd.copyWith(color: colors.onSurface),
          decoration: InputDecoration(
            errorText: widget.errorText,
            fillColor: _hasFocus
                ? colors.surface
                : colors.surfaceContainerHighest,
            suffixIconConstraints: const BoxConstraints(),
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.lg),
              child: Text(
                widget.unitLabel,
                style: AppTextStyles.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
            focusedBorder: PillHaloInputBorder(
              haloColor: haloColor,
              haloWidth: AppSpacing.xs,
              borderRadius: radius,
              borderSide: BorderSide(
                color: colors.onSurface,
                width: AppSpacing.xxs,
              ),
            ),
            focusedErrorBorder: PillHaloInputBorder(
              haloColor: haloColor,
              haloWidth: AppSpacing.xs,
              borderRadius: radius,
              borderSide: const BorderSide(
                color: AppColors.sale,
                width: AppSpacing.xxs,
              ),
            ),
          ),
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
        ),
      ],
    );
  }
}
