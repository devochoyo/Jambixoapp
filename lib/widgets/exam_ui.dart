import 'package:flutter/material.dart';
import '../theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Formatting helpers
// ─────────────────────────────────────────────────────────────────────────────

/// 02:00:00
String formatClock(int seconds) {
  final int h = seconds ~/ 3600;
  final int m = (seconds % 3600) ~/ 60;
  final int s = seconds % 60;
  return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
}

/// 2:00:00
String formatClockShort(int seconds) {
  final int h = seconds ~/ 3600;
  final int m = (seconds % 3600) ~/ 60;
  final int s = seconds % 60;
  return "$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
}

String optionLabel(int index) {
  const labels = ['A', 'B', 'C', 'D'];
  return index < labels.length ? labels[index] : '${index + 1}';
}

// ─────────────────────────────────────────────────────────────────────────────
// Question text (with underlined words/letters)
// ─────────────────────────────────────────────────────────────────────────────

/// Renders question text with underlined words/letters.
///
/// Handles three patterns:
/// 1. **word**  → underline that word (explicit marker)
/// 2. "underlined letter: word"  → underline the whole word after the colon
/// 3. "underlined word: Sentence ends with targetword."
///    → underline the last word of the sentence after the colon
Widget buildQuestionText(
  String text, {
  double fontSize = 15.5,
  FontWeight weight = FontWeight.w500,
  Color color = JX.ink,
  double height = 1.5,
  double ls = -0.1,
}) {
  final TextStyle base = jx(fontSize, weight, color, ls: ls, height: height);
  const TextStyle underline =
      TextStyle(decoration: TextDecoration.underline);
  final String processed = text;

  // Pattern 1 – "underlined letter: word" / "underlined word: sentence."
  if (!processed.contains('**')) {
    final colonPattern = RegExp(
      r'(underlined (?:letter|word|letters):\s+)(.*)',
      caseSensitive: false,
      dotAll: true,
    );
    final colonMatch = colonPattern.firstMatch(processed);
    if (colonMatch != null) {
      final prefix = processed.substring(
          0, colonMatch.start + colonMatch.group(1)!.length);
      final afterColon = colonMatch.group(2)!;

      final isLetterType =
          RegExp(r'underlined letters?:', caseSensitive: false)
              .hasMatch(processed);

      if (isLetterType) {
        return Text.rich(
          TextSpan(
            style: base,
            children: [
              TextSpan(text: prefix),
              TextSpan(text: afterColon, style: underline),
            ],
          ),
        );
      } else {
        final lastWordPattern =
            RegExp(r'^(.*\s)(\S+?)([.!?]*)$', dotAll: true);
        final lm = lastWordPattern.firstMatch(afterColon);
        if (lm != null) {
          return Text.rich(
            TextSpan(
              style: base,
              children: [
                TextSpan(text: prefix + lm.group(1)!),
                TextSpan(text: lm.group(2), style: underline),
                TextSpan(text: lm.group(3)),
              ],
            ),
          );
        }
      }
    }
  }

  // Pattern 2 – explicit **word** markers.
  final List<TextSpan> spans = [];
  final RegExp boldPattern = RegExp(r'\*\*(.*?)\*\*');
  int lastEnd = 0;
  for (final match in boldPattern.allMatches(processed)) {
    if (match.start > lastEnd) {
      spans.add(TextSpan(text: processed.substring(lastEnd, match.start)));
    }
    spans.add(TextSpan(text: match.group(1), style: underline));
    lastEnd = match.end;
  }
  if (lastEnd < processed.length) {
    spans.add(TextSpan(text: processed.substring(lastEnd)));
  }

  return Text.rich(
    TextSpan(
      style: base,
      children: spans.isEmpty ? [TextSpan(text: processed)] : spans,
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Header (mode label, timer, calculator button)
// ─────────────────────────────────────────────────────────────────────────────

class QuizHeader extends StatelessWidget {
  final bool isPractice;
  final int secondsLeft;
  final VoidCallback onCalculator;

  const QuizHeader({
    super.key,
    required this.isPractice,
    required this.secondsLeft,
    required this.onCalculator,
  });

  @override
  Widget build(BuildContext context) {
    final double extra = statusExtra(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 26 + extra, 20, 22),
      decoration: const BoxDecoration(
        color: JX.green,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isPractice ? 'PRACTICE MODE' : 'EXAM MODE',
                  style: jx(
                    10.5,
                    FontWeight.w700,
                    isPractice ? JX.gold : const Color(0xFFBFD3C7),
                    ls: 0.8,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  formatClock(secondsLeft),
                  style: jx(
                    23,
                    FontWeight.w800,
                    isPractice ? Colors.white : JX.gold,
                    ls: -0.3,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: Colors.white.withOpacity(0.14),
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onCalculator,
              child: const SizedBox(
                width: 46,
                height: 46,
                child: Icon(Icons.calculate_outlined,
                    color: Colors.white, size: 23),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Subject chips
// ─────────────────────────────────────────────────────────────────────────────

class SubjectChips extends StatelessWidget {
  final List<String> names;
  final int activeIndex;
  final ValueChanged<int> onTap;
  final double height;
  final double fontSize;
  final EdgeInsets padding;

  const SubjectChips({
    super.key,
    required this.names,
    required this.activeIndex,
    required this.onTap,
    this.height = 38,
    this.fontSize = 13.5,
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: names.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final bool isActive = activeIndex == index;
          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive ? JX.green : Colors.white,
                border: Border.all(
                  color: isActive ? JX.green : JX.outline,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(height / 2),
              ),
              child: Text(
                names[index],
                style: jx(fontSize, FontWeight.w600,
                    isActive ? Colors.white : JX.green,
                    ls: -0.2),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// "Question 1 / 40" row, progress bar, question card
// ─────────────────────────────────────────────────────────────────────────────

class QuestionHeaderRow extends StatelessWidget {
  final int index;
  final int total;
  final String subject;

  const QuestionHeaderRow({
    super.key,
    required this.index,
    required this.total,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Question ${index + 1}',
                  style: jx(14, FontWeight.w700, JX.ink, ls: -0.2),
                ),
                TextSpan(
                  text: ' / $total',
                  style: jx(14, FontWeight.w500, JX.muted, ls: -0.2),
                ),
              ],
            ),
          ),
        ),
        Container(
          height: 26,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: JX.mintTile,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Text(
            subject,
            style: jx(12, FontWeight.w700, JX.green, ls: -0.1),
          ),
        ),
      ],
    );
  }
}

class QuizProgressBar extends StatelessWidget {
  final double value; // 0..1

  const QuizProgressBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: SizedBox(
        height: 5,
        width: double.infinity,
        child: Stack(
          children: [
            Container(color: const Color(0xFFDCE5DF)),
            FractionallySizedBox(
              widthFactor: value.clamp(0.0, 1.0).toDouble(),
              child: Container(color: JX.gold),
            ),
          ],
        ),
      ),
    );
  }
}

class QuestionCard extends StatelessWidget {
  final Widget child;
  const QuestionCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: JX.border),
      ),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Option tile
// ─────────────────────────────────────────────────────────────────────────────

enum OptionVisual { idle, selected, correct, wrong }

class OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final OptionVisual visual;
  final VoidCallback? onTap;

  const OptionTile({
    super.key,
    required this.label,
    required this.text,
    required this.visual,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color border = const Color(0xFFDCE5DF);
    double borderWidth = 1;
    Color badgeBg = JX.tile;
    Color badgeText = JX.muted;
    Color textColor = JX.ink;

    switch (visual) {
      case OptionVisual.selected:
        bg = JX.mint;
        border = JX.green;
        borderWidth = 1.5;
        badgeBg = JX.green;
        badgeText = Colors.white;
        textColor = JX.green;
        break;
      case OptionVisual.correct:
        bg = JX.okBg;
        border = JX.ok;
        borderWidth = 1.5;
        badgeBg = JX.ok;
        badgeText = Colors.white;
        textColor = JX.okText;
        break;
      case OptionVisual.wrong:
        bg = JX.badBg;
        border = JX.bad;
        borderWidth = 1.5;
        badgeBg = JX.bad;
        badgeText = Colors.white;
        textColor = JX.badText;
        break;
      case OptionVisual.idle:
        break;
    }

    final bool showIcon =
        visual == OptionVisual.correct || visual == OptionVisual.wrong;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border, width: borderWidth),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: badgeBg,
                shape: BoxShape.circle,
              ),
              child: Text(
                label,
                style: jx(14, FontWeight.w700, badgeText),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: jx(14.5, FontWeight.w500, textColor,
                    ls: -0.2, height: 1.35),
              ),
            ),
            if (showIcon) ...[
              const SizedBox(width: 10),
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: visual == OptionVisual.correct ? JX.ok : JX.bad,
                ),
                child: Icon(
                  visual == OptionVisual.correct
                      ? Icons.check_rounded
                      : Icons.close_rounded,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Explanation card (practice mode)
// ─────────────────────────────────────────────────────────────────────────────

class ExplanationCard extends StatelessWidget {
  /// When null the card is "locked" and shows [lockedText] with a chevron.
  final String? explanation;
  final String lockedText;
  final VoidCallback? onTap;

  const ExplanationCard({
    super.key,
    required this.explanation,
    this.lockedText = 'Tap to view the step-by-step solution.',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const Color brown = Color(0xFF5C3D00);
    final bool unlocked = explanation != null;

    return GestureDetector(
      onTap: unlocked ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 15, 16, 15),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF6DF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: JX.gold, width: 1.5),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 1),
              child: Icon(Icons.menu_book_outlined, size: 22, color: brown),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: jx(14, FontWeight.w500, brown, ls: -0.2, height: 1.25),
                  children: [
                    TextSpan(
                      text: 'Explanation. ',
                      style: jx(14, FontWeight.w800, brown,
                          ls: -0.2, height: 1.25),
                    ),
                    TextSpan(text: unlocked ? explanation : lockedText),
                  ],
                ),
              ),
            ),
            if (!unlocked)
              const Padding(
                padding: EdgeInsets.only(left: 6),
                child: Icon(Icons.chevron_right_rounded,
                    size: 22, color: brown),
              ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Footer panel (Previous / Next / Submit)
// ─────────────────────────────────────────────────────────────────────────────

class QuizFooter extends StatelessWidget {
  final bool canGoPrevious;
  final bool canGoNext;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onSubmit;

  /// True when an ad strip is rendered right under this footer, so the
  /// system bottom inset is handled by the ad strip instead.
  final bool hasAdBelow;

  const QuizFooter({
    super.key,
    required this.canGoPrevious,
    required this.canGoNext,
    required this.onPrevious,
    required this.onNext,
    required this.onSubmit,
    this.hasAdBelow = false,
  });

  @override
  Widget build(BuildContext context) {
    final double inset = MediaQuery.of(context).padding.bottom;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 16, 20, 14 + (hasAdBelow ? 0 : inset)),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: JXOutlineButton(
                  label: 'Previous',
                  height: 52,
                  radius: 14,
                  fontSize: 15,
                  onPressed: canGoPrevious ? onPrevious : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: JXButton(
                  label: 'Next',
                  height: 52,
                  radius: 14,
                  fontSize: 15,
                  onPressed: canGoNext ? onNext : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          JXButton(
            label: 'Submit exam',
            height: 52,
            radius: 14,
            fontSize: 16,
            background: JX.gold,
            foreground: JX.green,
            onPressed: onSubmit,
          ),
        ],
      ),
    );
  }
}

/// Grey strip that wraps a loaded banner ad (shows "Advertisement" feel).
class AdStrip extends StatelessWidget {
  final Widget ad;
  final double height;

  const AdStrip({super.key, required this.ad, required this.height});

  @override
  Widget build(BuildContext context) {
    final double inset = MediaQuery.of(context).padding.bottom;
    return Container(
      width: double.infinity,
      color: JX.adBg,
      padding: EdgeInsets.only(bottom: inset),
      alignment: Alignment.center,
      height: height + inset,
      child: ad,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Finish exam bottom sheet
// ─────────────────────────────────────────────────────────────────────────────

/// Shows the "Finish exam?" confirmation sheet. Resolves to `true` when the
/// student confirms the submission, otherwise `false`.
Future<bool> showFinishSheet(
  BuildContext context, {
  required String title,
  required int answered,
  required int total,
  required int secondsLeft,
}) async {
  final bool? result = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    barrierColor: JX.scrim,
    elevation: 0,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) {
      final double inset = MediaQuery.of(sheetContext).padding.bottom;
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + clampD(inset, 8, 40)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SheetHandle(),
              const SizedBox(height: 23.5),
              Container(
                width: 68,
                height: 68,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: JX.warnBg,
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  size: 34,
                  color: Color(0xFF8A5A00),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: jx(22, FontWeight.w800, JX.ink, ls: -0.5, height: 1.2),
              ),
              const SizedBox(height: 8.5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  "Once you submit, you can\u2019t go back and change your answers.",
                  textAlign: TextAlign.center,
                  style: jx(13.5, FontWeight.w400, JX.muted,
                      ls: -0.1, height: 1.6),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _StatBox(
                      value: '$answered',
                      label: 'Answered',
                      valueColor: JX.green,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatBox(
                      value: '${total - answered}',
                      label: 'Unanswered',
                      valueColor: JX.warnStrong,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatBox(
                      value: formatClockShort(secondsLeft),
                      label: 'Time left',
                      valueColor: JX.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              JXButton(
                label: 'Yes, submit',
                height: 56,
                radius: 16,
                fontSize: 15.5,
                onPressed: () => Navigator.pop(sheetContext, true),
              ),
              const SizedBox(height: 10.5),
              JXOutlineButton(
                label: 'Continue exam',
                height: 56,
                radius: 16,
                fontSize: 14.5,
                onPressed: () => Navigator.pop(sheetContext, false),
              ),
            ],
          ),
        ),
      );
    },
  );
  return result ?? false;
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;
  final Color valueColor;

  const _StatBox({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68.5,
      decoration: BoxDecoration(
        color: JX.statBg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: jx(20, FontWeight.w800, valueColor, ls: -0.4, height: 1.2),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: jx(11.5, FontWeight.w500, JX.muted, ls: -0.1),
          ),
        ],
      ),
    );
  }
}
