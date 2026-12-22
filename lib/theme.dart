import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Jambixo design tokens (colors, typography helpers, shared widgets).
class JX {
  JX._();

  static const String fontFamily = 'PlusJakartaSans';

  // Brand
  static const Color green = Color(0xFF0D4D2B);
  static const Color gold = Color(0xFFF6B83B);
  static const Color greenCircle = Color(0xFF10683A);

  // Surfaces
  static const Color bg = Color(0xFFF5F8F6);
  static const Color card = Colors.white;
  static const Color border = Color(0xFFE3EAE5);
  static const Color divider = Color(0xFFE9EFEB);
  static const Color outline = Color(0xFFCBD8D0);
  static const Color tile = Color(0xFFEDF2EF);
  static const Color mint = Color(0xFFEEF6F1);
  static const Color mintTile = Color(0xFFE3F0E8);
  static const Color statBg = Color(0xFFF3F7F4);
  static const Color adBg = Color(0xFFEAEEEC);
  static const Color disabledBg = Color(0xFFE6EBE8);
  static const Color disabledText = Color(0xFF8A9A91);
  static const Color handle = Color(0xFFD5DED8);

  // Text
  static const Color ink = Color(0xFF10281B);
  static const Color muted = Color(0xFF5A6B61);
  static const Color body = Color(0xFF3D4F45);
  static const Color placeholder = Color(0xFF7E9186);

  // Status
  static const Color okBg = Color(0xFFE7F5EC);
  static const Color ok = Color(0xFF16803D);
  static const Color okText = Color(0xFF0F6B30);
  static const Color badBg = Color(0xFFFDECEA);
  static const Color bad = Color(0xFFD6453D);
  static const Color badText = Color(0xFFA12A23);
  static const Color warnBg = Color(0xFFFFF1CC);
  static const Color warnText = Color(0xFF7A4E00);
  static const Color warnStrong = Color(0xFFA35200);
  static const Color amber = Color(0xFFC26A00);

  // Dark green scrim used behind bottom sheets
  static const Color scrim = Color(0xA3031C10);
}

/// Plus Jakarta Sans text style helper.
TextStyle jx(
  double size,
  FontWeight weight,
  Color color, {
  double ls = 0,
  double? height,
  TextDecoration? decoration,
}) {
  return TextStyle(
    fontFamily: JX.fontFamily,
    fontFamilyFallback: const ['Roboto'],
    fontSize: size,
    fontWeight: weight,
    color: color,
    letterSpacing: ls,
    height: height,
    decoration: decoration,
  );
}

/// The designs assume a ~24dp status bar. Phones with a taller status bar
/// (notch / punch-hole) get the extra height added on top of headers so the
/// content never sits under the system icons.
double statusExtra(BuildContext context) {
  final double top = MediaQuery.of(context).padding.top;
  return clampD(top - 24, 0, 48);
}

/// Type-safe clamp for doubles.
double clampD(double value, double min, double max) {
  if (value < min) return min;
  if (value > max) return max;
  return value;
}

/// Rounded white sheet drag handle.
class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: JX.handle,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

/// Filled primary button (dark green) used across the app.
class JXButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  final double radius;
  final double fontSize;
  final Color background;
  final Color foreground;
  final double letterSpacing;

  const JXButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.height = 52,
    this.radius = 18,
    this.fontSize = 16,
    this.background = JX.green,
    this.foreground = Colors.white,
    this.letterSpacing = -0.2,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: JX.disabledBg,
          disabledForegroundColor: JX.disabledText,
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        child: Text(
          label,
          style: jx(fontSize, FontWeight.w700,
              onPressed == null ? JX.disabledText : foreground,
              ls: letterSpacing),
        ),
      ),
    );
  }
}

/// Outlined secondary button (white with grey-green outline).
class JXOutlineButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  final double radius;
  final double fontSize;
  final Color foreground;

  const JXOutlineButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.height = 52,
    this.radius = 18,
    this.fontSize = 16,
    this.foreground = JX.green,
  });

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: foreground,
          padding: EdgeInsets.zero,
          side: const BorderSide(color: JX.outline, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        child: Text(
          label,
          style: jx(fontSize, FontWeight.w700,
              enabled ? foreground : JX.disabledText,
              ls: -0.2),
        ),
      ),
    );
  }
}

/// Circular progress ring used on the results screen.
class RingPainter extends CustomPainter {
  final double progress; // 0..1
  final double stroke;
  final Color track;
  final Color arc;

  RingPainter({
    required this.progress,
    this.stroke = 9,
    this.track = const Color(0x29FFFFFF),
    this.arc = JX.gold,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = Offset(size.width / 2, size.height / 2);
    final double r = (math.min(size.width, size.height) - stroke) / 2;
    final Rect rect = Rect.fromCircle(center: c, radius: r);

    final Paint trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    canvas.drawCircle(c, r, trackPaint);

    final Paint arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = arc;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * clampD(progress, 0, 1),
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant RingPainter old) =>
      old.progress != progress ||
      old.stroke != stroke ||
      old.track != track ||
      old.arc != arc;
}


/// Icon used for each subject (shared by the subject list and results).
IconData subjectIcon(String name) {
  switch (name) {
    case "Physics":
      return Icons.bolt_outlined;
    case "Chemistry":
      return Icons.science_outlined;
    case "Biology":
      return Icons.eco_outlined;
    case "The Lekki Headmaster":
      return Icons.book_outlined;
    case "Mathematics":
      return Icons.functions_rounded;
    case "Use of English":
      return Icons.menu_book_outlined;
    case "Economics":
      return Icons.pie_chart_outline_rounded;
    case "Government":
      return Icons.account_balance_outlined;
    case "Geography":
      return Icons.public_rounded;
    case "Commerce":
      return Icons.storefront_outlined;
    case "CRS":
      return Icons.church_outlined;
    case "IRS":
      return Icons.mosque_outlined;
    case "Literature":
      return Icons.history_edu_outlined;
    case "Agricultural Science":
      return Icons.agriculture_outlined;
    default:
      return Icons.book_outlined;
  }
}
