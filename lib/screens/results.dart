import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/exam_state.dart';
import '../models/question.dart';
import '../purchase_service.dart';
import '../theme.dart';
import '../widgets/exam_ui.dart';
import '../widgets/unlock.dart';
import 'exam.dart';
import 'practice.dart';

class _SubjectScore {
  final String name;
  final int correct;
  final int total;
  _SubjectScore(this.name, this.correct, this.total);

  /// Every question is worth 2.5 marks (40 questions = 100).
  double get score => correct * 2.5;
}

class ResultsScreen extends StatelessWidget {
  final List<ExamSession> sessions;

  /// Whether the finished session was a practice run (used by "Retake exam").
  final bool isPractice;

  const ResultsScreen({
    super.key,
    required this.sessions,
    this.isPractice = false,
  });

  List<_SubjectScore> get _scores => sessions.map((s) {
        final int correct = s.questions
            .where((q) => q.selectedOptionIndex == q.correctAnswerIndex)
            .length;
        return _SubjectScore(s.subjectName, correct, s.questions.length);
      }).toList();

  String _fmt(double v) => v.round().toString();

  void _retake(BuildContext context) {
    for (final s in sessions) {
      for (final q in s.questions) {
        q.reset();
      }
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => isPractice
            ? PracticeScreen(sessions: sessions)
            : ExamScreen(sessions: sessions),
      ),
    );
  }

  Future<void> _share(BuildContext context, double score, double maxScore,
      List<_SubjectScore> scores) async {
    final StringBuffer b = StringBuffer();
    b.writeln('My Jambixo result: ${_fmt(score)}/${_fmt(maxScore)}');
    for (final s in scores) {
      b.writeln('${s.name}: ${_fmt(s.score)}/100');
    }
    await Clipboard.setData(ClipboardData(text: b.toString().trim()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        content: const Text('Result copied to clipboard'),
      ),
    );
  }

  void _openReview(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: JX.scrim,
      elevation: 0,
      constraints: BoxConstraints(maxHeight: height - 56),
      builder: (_) => _ReviewSheet(sessions: sessions),
    );
  }

  @override
  Widget build(BuildContext context) {
    final examState = ExamState(selectedSessions: sessions);
    final List<_SubjectScore> scores = _scores;
    final double score = examState.finalScore;
    int totalQuestions = 0;
    for (final s in sessions) {
      totalQuestions += s.questions.length;
    }
    final double maxScore = totalQuestions * 2.5;
    final double fraction = maxScore <= 0 ? 0 : score / maxScore;
    final int percent = (fraction * 100).round();

    _SubjectScore? strongest;
    _SubjectScore? weakest;
    for (final s in scores) {
      if (strongest == null || s.score > strongest.score) strongest = s;
      if (weakest == null || s.score < weakest.score) weakest = s;
    }
    final double average = scores.isEmpty ? 0 : score / scores.length;

    final double extra = statusExtra(context);
    final double bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: JX.bg,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ====================== HEADER ======================
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(0, 10 + extra, 0, 27),
                    decoration: const BoxDecoration(
                      color: JX.green,
                      borderRadius:
                          BorderRadius.vertical(bottom: Radius.circular(32)),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: SizedBox(
                            height: 40,
                            child: Row(
                              children: [
                                _HeaderIconButton(
                                  icon: Icons.chevron_left_rounded,
                                  size: 30,
                                  tooltip: 'Back to dashboard',
                                  onTap: () => Navigator.of(context)
                                      .popUntil((route) => route.isFirst),
                                ),
                                Expanded(
                                  child: Text(
                                    'Results',
                                    textAlign: TextAlign.center,
                                    style: jx(18, FontWeight.w700,
                                        Colors.white,
                                        ls: -0.3),
                                  ),
                                ),
                                _HeaderIconButton(
                                  icon: Icons.ios_share_rounded,
                                  size: 22,
                                  tooltip: 'Share result',
                                  onTap: () => _share(
                                      context, score, maxScore, scores),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 19),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(23, 0, 20, 0),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 102,
                                height: 102,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CustomPaint(
                                      size: const Size(102, 102),
                                      painter: RingPainter(progress: fraction),
                                    ),
                                    Text(
                                      '$percent%',
                                      style: jx(24, FontWeight.w800,
                                          Colors.white,
                                          ls: -0.5),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 23),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Overall score',
                                      style: jx(
                                          15,
                                          FontWeight.w500,
                                          Colors.white.withOpacity(0.72),
                                          ls: -0.2,
                                          height: 1.3),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.baseline,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(
                                          _fmt(score),
                                          style: jx(53.5, FontWeight.w800,
                                              Colors.white,
                                              ls: -5, height: 1.0),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          '/ ${_fmt(maxScore)}',
                                          style: jx(
                                              22,
                                              FontWeight.w600,
                                              Colors.white.withOpacity(0.55),
                                              ls: -0.3),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ====================== SUBJECT SCORES ======================
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    child: Text(
                      'Subject scores',
                      style: jx(17, FontWeight.w800, JX.ink,
                          ls: -0.4, height: 1.3),
                    ),
                  ),
                  const SizedBox(height: 11),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final double w = (constraints.maxWidth - 12) / 2;
                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: scores
                              .map((s) => SizedBox(
                                    width: w,
                                    child: _SubjectCard(score: s),
                                  ))
                              .toList(),
                        );
                      },
                    ),
                  ),

                  // ====================== HIGHLIGHTS ======================
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24.5, 20, 0),
                    child: Text(
                      'Highlights',
                      style: jx(17, FontWeight.w800, JX.ink,
                          ls: -0.4, height: 1.3),
                    ),
                  ),
                  const SizedBox(height: 11),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: JX.border),
                      ),
                      child: Column(
                        children: [
                          _HighlightRow(
                            label: 'Strongest subject',
                            value: strongest == null
                                ? '-'
                                : '${strongest.name} \u00B7 ${_fmt(strongest.score)}',
                          ),
                          const Divider(
                              height: 1, thickness: 1, color: JX.divider),
                          _HighlightRow(
                            label: 'Needs most work',
                            value: weakest == null
                                ? '-'
                                : '${weakest.name} \u00B7 ${_fmt(weakest.score)}',
                          ),
                          const Divider(
                              height: 1, thickness: 1, color: JX.divider),
                          _HighlightRow(
                            label: 'Average per subject',
                            value: _fmt(average),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // ====================== BOTTOM BAR ======================
          Container(
            padding: EdgeInsets.fromLTRB(
                20, 14, 20, 20 + clampD(bottomInset, 8, 40)),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: JX.border)),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: JXOutlineButton(
                    label: 'Retake exam',
                    height: 52,
                    radius: 16,
                    fontSize: 15.5,
                    onPressed: () => _retake(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 7,
                  child: JXButton(
                    label: 'Review answers',
                    height: 52,
                    radius: 16,
                    fontSize: 15.5,
                    onPressed: () => _openReview(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final String tooltip;
  final VoidCallback onTap;

  const _HeaderIconButton({
    required this.icon,
    required this.size,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, color: Colors.white, size: size),
        ),
      ),
    );
  }
}

class _SubjectCard extends StatelessWidget {
  final _SubjectScore score;
  const _SubjectCard({required this.score});

  @override
  Widget build(BuildContext context) {
    final double fraction = score.total == 0 ? 0 : score.correct / score.total;
    return Container(
      height: 118,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: JX.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: JX.mintTile,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(subjectIcon(score.name), size: 17, color: JX.green),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  score.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: jx(14, FontWeight.w600, JX.muted, ls: -0.3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13.5),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${score.score.round()}',
                style: jx(28, FontWeight.w800, JX.ink, ls: -0.8, height: 1.1),
              ),
              const SizedBox(width: 3),
              Text(
                '/100',
                style: jx(13.5, FontWeight.w500, JX.muted, ls: 0),
              ),
            ],
          ),
          const SizedBox(height: 10.7),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: SizedBox(
              height: 5,
              child: Stack(
                children: [
                  Container(color: JX.disabledBg),
                  FractionallySizedBox(
                    widthFactor: clampD(fraction, 0, 1),
                    child: Container(color: JX.green),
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

class _HighlightRow extends StatelessWidget {
  final String label;
  final String value;
  const _HighlightRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 17),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: jx(15, FontWeight.w500, JX.muted, ls: -0.3),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: jx(15, FontWeight.w700, JX.ink, ls: -0.3),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Review answers bottom sheet
// ─────────────────────────────────────────────────────────────────────────────

enum _Status { correct, wrong, skipped }

_Status _statusOf(Question q) {
  if (q.selectedOptionIndex == null) return _Status.skipped;
  return q.selectedOptionIndex == q.correctAnswerIndex
      ? _Status.correct
      : _Status.wrong;
}

class _ReviewSheet extends StatefulWidget {
  final List<ExamSession> sessions;
  const _ReviewSheet({required this.sessions});

  @override
  State<_ReviewSheet> createState() => _ReviewSheetState();
}

class _ReviewSheetState extends State<_ReviewSheet> {
  int _subject = 0;
  int _question = 0;
  final ScrollController _grid = ScrollController();
  bool _explanationReady = false;

  ExamSession get _session => widget.sessions[_subject];

  @override
  void initState() {
    super.initState();
    _question = _firstToReview(_session);
    ExplanationAccessManager.init().then((_) {
      if (mounted) setState(() => _explanationReady = true);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollGridToSelected());
  }

  @override
  void dispose() {
    _grid.dispose();
    super.dispose();
  }

  /// Open on the first question that was answered wrongly (or skipped).
  int _firstToReview(ExamSession s) {
    for (int i = 0; i < s.questions.length; i++) {
      if (_statusOf(s.questions[i]) != _Status.correct) return i;
    }
    return 0;
  }

  void _scrollGridToSelected() {
    if (!_grid.hasClients) return;
    const double pitch = 44; // 36 circle + 8 gap
    final double viewport = _grid.position.viewportDimension;
    final double target = _question * pitch - (viewport / 2) + 18;
    _grid.animateTo(
      clampD(target, 0, _grid.position.maxScrollExtent),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  void _goTo(int index) {
    setState(() => _question = index);
    _scrollGridToSelected();
  }

  @override
  Widget build(BuildContext context) {
    final session = _session;
    final q = session.questions[_question];
    final _Status status = _statusOf(q);
    final int correctCount = session.questions
        .where((x) => _statusOf(x) == _Status.correct)
        .length;
    final double bottomInset = MediaQuery.of(context).padding.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // ---------------- white header block ----------------
          Container(
            color: Colors.white,
            width: double.infinity,
            padding: const EdgeInsets.only(top: 12, bottom: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(child: SheetHandle()),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Review answers',
                              style: jx(21, FontWeight.w800, JX.ink,
                                  ls: -0.4, height: 1.2),
                            ),
                            Text(
                              '${session.subjectName} \u00B7 $correctCount of ${session.questions.length} correct',
                              style: jx(13.5, FontWeight.w500, JX.muted,
                                  ls: -0.2, height: 1.3),
                            ),
                          ],
                        ),
                      ),
                      Material(
                        color: JX.tile,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.pop(context),
                          child: const SizedBox(
                            width: 38,
                            height: 38,
                            child: Icon(Icons.close_rounded,
                                size: 20, color: JX.ink),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15.4),
                SubjectChips(
                  height: 35,
                  fontSize: 14,
                  names: widget.sessions.map((s) => s.subjectName).toList(),
                  activeIndex: _subject,
                  onTap: (i) {
                    setState(() {
                      _subject = i;
                      _question = _firstToReview(widget.sessions[i]);
                    });
                    WidgetsBinding.instance
                        .addPostFrameCallback((_) => _scrollGridToSelected());
                  },
                ),
                const SizedBox(height: 14.3),
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    controller: _grid,
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: session.questions.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) => _NumberDot(
                      number: i + 1,
                      status: _statusOf(session.questions[i]),
                      selected: i == _question,
                      onTap: () => _goTo(i),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: const [
                      _LegendItem(color: JX.ok, label: 'Correct'),
                      SizedBox(width: 16),
                      _LegendItem(color: JX.bad, label: 'Wrong'),
                      SizedBox(width: 16),
                      _LegendItem(color: JX.gold, label: 'Skipped'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ---------------- scrolling question body ----------------
          Expanded(
            child: Container(
              color: JX.bg,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: JX.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Question ${_question + 1} of ${session.questions.length}',
                                  style: jx(13.5, FontWeight.w500, JX.muted,
                                      ls: -0.2, height: 1.3),
                                ),
                              ),
                              Text(
                                status == _Status.correct
                                    ? 'Correct'
                                    : status == _Status.wrong
                                        ? 'Wrong'
                                        : 'Skipped',
                                style: jx(
                                  13.5,
                                  FontWeight.w700,
                                  status == _Status.correct
                                      ? JX.okText
                                      : status == _Status.wrong
                                          ? const Color(0xFFC23B33)
                                          : JX.amber,
                                  ls: -0.2,
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          buildQuestionText(
                            q.questionText,
                            fontSize: 17,
                            weight: FontWeight.w700,
                            height: 1.3,
                            ls: -0.2,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...List.generate(q.options.length, (i) {
                      final bool isCorrect = i == q.correctAnswerIndex;
                      final bool isPicked = q.selectedOptionIndex == i;
                      OptionVisual visual = OptionVisual.idle;
                      if (isCorrect) {
                        visual = OptionVisual.correct;
                      } else if (isPicked) {
                        visual = OptionVisual.wrong;
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: OptionTile(
                          label: optionLabel(i),
                          text: q.options[i],
                          visual: visual,
                        ),
                      );
                    }),
                    if (q.explanation != null && q.isCalculative) ...[
                      const SizedBox(height: 4),
                      _ReviewExplanation(
                        text: q.explanation!,
                        unlocked: PurchaseService.instance.adsRemoved ||
                            (_explanationReady &&
                                ExplanationAccessManager.adUnlockedToday),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          // ---------------- bottom bar ----------------
          Container(
            padding: EdgeInsets.fromLTRB(
                20, 13, 20, 20 + clampD(bottomInset, 8, 40)),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: JX.border)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: JXOutlineButton(
                    label: 'Previous',
                    height: 52,
                    radius: 16,
                    fontSize: 15.5,
                    onPressed: _question > 0 ? () => _goTo(_question - 1) : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: JXButton(
                    label: 'Next',
                    height: 52,
                    radius: 16,
                    fontSize: 15.5,
                    onPressed: _question < session.questions.length - 1
                        ? () => _goTo(_question + 1)
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NumberDot extends StatelessWidget {
  final int number;
  final _Status status;
  final bool selected;
  final VoidCallback onTap;

  const _NumberDot({
    required this.number,
    required this.status,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    switch (status) {
      case _Status.correct:
        bg = JX.okBg;
        fg = JX.okText;
        break;
      case _Status.wrong:
        bg = JX.badBg;
        fg = JX.badText;
        break;
      case _Status.skipped:
        bg = JX.warnBg;
        fg = JX.warnText;
        break;
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 36,
        height: 44,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            if (selected)
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: JX.green, width: 2),
                ),
              ),
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(shape: BoxShape.circle, color: bg),
              child: Text(
                '$number',
                style: jx(15, FontWeight.w700, fg),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 6.5),
        Text(
          label,
          style: jx(13, FontWeight.w500, JX.muted, ls: -0.2, height: 1.3),
        ),
      ],
    );
  }
}

class _ReviewExplanation extends StatelessWidget {
  final String text;
  final bool unlocked;
  const _ReviewExplanation({required this.text, required this.unlocked});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 15, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: JX.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.menu_book_outlined, size: 20, color: JX.green),
              const SizedBox(width: 10),
              Text(
                'Explanation',
                style: jx(14.5, FontWeight.w800, JX.green, ls: -0.3),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            unlocked
                ? text
                : 'Explanations are unlocked from Practice mode (watch a short ad) or by removing ads.',
            style: jx(14, FontWeight.w400, JX.body, ls: -0.05, height: 1.5),
          ),
        ],
      ),
    );
  }
}
