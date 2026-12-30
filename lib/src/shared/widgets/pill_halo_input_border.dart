import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Pill [OutlineInputBorder] that paints a soft outer ring around the input
/// box without shifting layout or wrapping validation error text.
class PillHaloInputBorder extends OutlineInputBorder {
  const PillHaloInputBorder({
    required this.haloColor,
    required this.haloWidth,
    super.borderSide,
    super.borderRadius,
  });

  final Color haloColor;
  final double haloWidth;

  @override
  PillHaloInputBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
    double? gapPadding,
    Color? haloColor,
    double? haloWidth,
  }) {
    return PillHaloInputBorder(
      haloColor: haloColor ?? this.haloColor,
      haloWidth: haloWidth ?? this.haloWidth,
      borderSide: borderSide ?? this.borderSide,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) {
    if (a is PillHaloInputBorder) {
      return PillHaloInputBorder(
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
    if (b is PillHaloInputBorder) {
      return PillHaloInputBorder(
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
        other is PillHaloInputBorder &&
        other.haloColor == haloColor &&
        other.haloWidth == haloWidth;
  }

  @override
  int get hashCode => Object.hash(super.hashCode, haloColor, haloWidth);
}
