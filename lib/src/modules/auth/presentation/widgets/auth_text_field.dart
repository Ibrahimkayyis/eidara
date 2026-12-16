import 'dart:ui' show lerpDouble;

import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Auth form field with an external top label and pill-shaped filled input
/// following `DESIGN.md` (`search-pill` & `search-pill-focused`).
///
/// When focused, the fill transitions to the active canvas surface with a 2px
/// high-contrast border and soft outer halo ring.
class AuthTextField extends StatefulWidget {
  const AuthTextField({
    required this.label,
    required this.hintText,
    required this.controller,
    super.key,
    this.focusNode,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.autofillHints,
    this.obscureText = false,
    this.enabled = true,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.suffixIcon,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final bool enabled;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final Widget? suffixIcon;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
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
  void didUpdateWidget(covariant AuthTextField oldWidget) {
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
        TextFormField(
          controller: widget.controller,
          focusNode: _effectiveFocusNode,
          keyboardType: widget.keyboardType,
          textCapitalization: widget.textCapitalization,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          obscureText: widget.obscureText,
          enabled: widget.enabled,
          autocorrect: false,
          style: AppTextStyles.bodyMd.copyWith(color: colors.onSurface),
          decoration: InputDecoration(
            hintText: widget.hintText,
            suffixIcon: widget.suffixIcon,
            fillColor: _hasFocus
                ? colors.surface
                : colors.surfaceContainerHighest,
            focusedBorder: _PillHaloInputBorder(
              haloColor: haloColor,
              haloWidth: AppSpacing.xs,
              borderRadius: radius,
              borderSide: BorderSide(
                color: colors.onSurface,
                width: AppSpacing.xxs,
              ),
            ),
            focusedErrorBorder: _PillHaloInputBorder(
              haloColor: haloColor,
              haloWidth: AppSpacing.xs,
              borderRadius: radius,
              borderSide: const BorderSide(
                color: AppColors.sale,
                width: AppSpacing.xxs,
              ),
            ),
          ),
          validator: widget.validator,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onFieldSubmitted,
        ),
      ],
    );
  }
}

/// Pill [OutlineInputBorder] that paints a soft outer ring around the input
/// box without shifting layout or wrapping validation error text.
class _PillHaloInputBorder extends OutlineInputBorder {
  const _PillHaloInputBorder({
    required this.haloColor,
    required this.haloWidth,
    super.borderSide,
    super.borderRadius,
  });

  final Color haloColor;
  final double haloWidth;

  @override
  _PillHaloInputBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
    double? gapPadding,
    Color? haloColor,
    double? haloWidth,
  }) {
    return _PillHaloInputBorder(
      haloColor: haloColor ?? this.haloColor,
      haloWidth: haloWidth ?? this.haloWidth,
      borderSide: borderSide ?? this.borderSide,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) {
    if (a is _PillHaloInputBorder) {
      return _PillHaloInputBorder(
        haloColor: Color.lerp(a.haloColor, haloColor, t) ?? haloColor,
        haloWidth: lerpDouble(a.haloWidth, haloWidth, t) ?? haloWidth,
        borderSide: BorderSide.lerp(a.borderSide, borderSide, t),
        borderRadius:
            BorderRadius.lerp(a.borderRadius, borderRadius, t) ?? borderRadius,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) {
    if (b is _PillHaloInputBorder) {
      return _PillHaloInputBorder(
        haloColor: Color.lerp(haloColor, b.haloColor, t) ?? haloColor,
        haloWidth: lerpDouble(haloWidth, b.haloWidth, t) ?? haloWidth,
        borderSide: BorderSide.lerp(borderSide, b.borderSide, t),
        borderRadius:
            BorderRadius.lerp(borderRadius, b.borderRadius, t) ?? borderRadius,
      );
    }
    return super.lerpTo(b, t);
  }

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {
    if (haloWidth > 0) {
      final haloRect = rect.inflate(haloWidth / 2);
      final haloRadius = borderRadius + BorderRadius.circular(haloWidth / 2);
      final haloPaint = Paint()
        ..color = haloColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = haloWidth;
      canvas.drawRRect(haloRadius.toRRect(haloRect), haloPaint);
    }
    super.paint(
      canvas,
      rect,
      gapStart: gapStart,
      gapExtent: gapExtent,
      gapPercentage: gapPercentage,
      textDirection: textDirection,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return super == other &&
        other is _PillHaloInputBorder &&
        other.haloColor == haloColor &&
        other.haloWidth == haloWidth;
  }

  @override
  int get hashCode => Object.hash(super.hashCode, haloColor, haloWidth);
}
