import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'selection.dart';
import '../theme.dart';
import '../widgets/remove_ads_button.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final double width = mq.size.width;
    final double statusTop = math.max(mq.padding.top, 24.0);
    final double bottomPad = math.max(61.0, 28 + mq.padding.bottom);

    // Bottom white sheet: 26 top padding + 20 row + 18 gap + 55 button.
    final double sheetHeight = 26 + 20 + 18 + 55 + bottomPad;

    // Students photo (1170 x 1206) is shown full-width, sitting on the sheet.
    final double photoHeight = width * 1206 / 1170;

    return Scaffold(
      backgroundColor: JX.green,
      body: Stack(
        children: [
          // ── Decorative circles ──────────────────────────────────────────
          Positioned(
            left: (width - 420) / 2,
            bottom: sheetHeight + 44,
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.045),
                  width: 1,
                ),
              ),
            ),
          ),
          Positioned(
            left: (width - 336) / 2,
            bottom: sheetHeight + 42,
            child: Container(
              width: 336,
              height: 336,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: JX.greenCircle,
              ),
            ),
          ),

          // ── Students photo ──────────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: sheetHeight,
            height: photoHeight,
            child: Image.asset(
              'assets/students.png',
              fit: BoxFit.fitWidth,
              alignment: Alignment.bottomCenter,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox.shrink(),
            ),
          ),

          // ── Logo + headline ─────────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: Padding(
              padding: EdgeInsets.fromLTRB(24, statusTop + 22.5, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      'assets/logo_mark.png',
                      height: 54.6,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.auto_stories_rounded,
                          size: 48,
                          color: Colors.white,
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10.6),
                  Text.rich(
                    TextSpan(
                      style: jx(36, FontWeight.w800, Colors.white,
                          ls: -1.5, height: 1.05),
                      children: const [
                        TextSpan(text: 'Practice JAMB\nquestions '),
                        TextSpan(
                          text: 'for free.',
                          style: TextStyle(color: JX.gold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Timed practice that builds speed and confidence before exam day.',
                    style: jx(
                      15,
                      FontWeight.w400,
                      Colors.white.withOpacity(0.82),
                      ls: -0.1,
                      height: 1.47,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Remove ads pill ─────────────────────────────────────────────
          Positioned(
            top: statusTop + 4,
            right: 20,
            child: const RemoveAdsButton(),
          ),

          // ── Bottom sheet ────────────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: sheetHeight,
            child: Container(
              padding: EdgeInsets.fromLTRB(24, 26, 24, bottomPad),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 20,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const _CheckItem('No activation required'),
                        const SizedBox(width: 22),
                        const _CheckItem('100% free'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: JX.green.withOpacity(0.22),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: JXButton(
                      label: 'Get started',
                      height: 55,
                      radius: 18,
                      fontSize: 17.5,
                      letterSpacing: -0.4,
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SelectionScreen(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckItem extends StatelessWidget {
  final String text;
  const _CheckItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_rounded, size: 18, color: JX.ok),
        const SizedBox(width: 8),
        Text(
          text,
          style: jx(13.5, FontWeight.w500, JX.muted, ls: -0.2),
        ),
      ],
    );
  }
}
