import 'dart:async';
import 'package:flutter/material.dart';
import '../models/exam_state.dart';
import '../widgets/calculator.dart';
import '../widgets/unlock.dart';
import 'results.dart';
import '../ad_service.dart';
import '../purchase_service.dart';
import '../theme.dart';
import '../widgets/exam_ui.dart';

class PracticeScreen extends StatefulWidget {
  final List<ExamSession> sessions;
  const PracticeScreen({super.key, required this.sessions});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int currentSubjectIndex = 0;
  int currentQuestionIndex = 0;
  late Timer _timer;
  int _start = 7200; // 2 hours in seconds

  // ====================== ADS ======================
  final InterstitialController _interstitial = InterstitialController();
  final RewardedController _rewarded = RewardedController();

  // Explanation to show once the user earns the reward
  String? _pendingExplanation;

  // Questions whose explanation has been unlocked/revealed inline.
  final Set<Object> _revealedExplanations = {};

  @override
  void initState() {
    super.initState();
    startTimer();
    ExplanationAccessManager.init(); // load persisted explanation quota

    // Only load ads if the user hasn't purchased "Remove Ads".
    if (!PurchaseService.instance.adsRemoved) {
      _interstitial.start();
      _rewarded.start();
      AdService.ready.addListener(_onAdsReady);
    }
  }

  void _onAdsReady() {
    if (mounted) setState(() {});
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
        submitExam();
      } else {
        setState(() => _start--);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    AdService.ready.removeListener(_onAdsReady);
    _interstitial.dispose();
    _rewarded.dispose();
    super.dispose();
  }

  // ====================== SHOW INTERSTITIAL ======================
  void _showInterstitialAd() {
    _interstitial.show(() {
      if (mounted) submitExam();
    });
  }

  void submitExam() {
    _timer.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ResultsScreen(sessions: widget.sessions, isPractice: true),
      ),
    );
  }

  void _selectOption(int? selectedIndex) {
    if (selectedIndex == null) return;

    final currentQuestion =
        widget.sessions[currentSubjectIndex].questions[currentQuestionIndex];

    setState(() {
      currentQuestion.selectedOptionIndex = selectedIndex;
    });
  }

  // ====================== EXPLANATION ACCESS GATE ======================
  Future<void> _handleExplanationTap(String explanation) async {
    // Premium users have "Remove Ads" — skip all quota checks entirely.
    if (PurchaseService.instance.adsRemoved) {
      _revealExplanation(explanation);
      return;
    }

    // Reload persisted state in case the 24-hour window just expired.
    await ExplanationAccessManager.refresh();

    if (!ExplanationAccessManager.needsUnlock) {
      // Tick the free counter only while the ad unlock hasn't been granted yet.
      if (!ExplanationAccessManager.adUnlockedToday) {
        await ExplanationAccessManager.recordFreeView();
      }
      if (mounted) _revealExplanation(explanation);
      return;
    }

    // User needs to watch an ad — check internet first.
    final online = await hasInternetConnection();
    if (!mounted) return;
    if (!online) {
      showNoInternetDialog(context);
      return;
    }

    _pendingExplanation = explanation;

    if (mounted) {
      await showUnlockAdDialog(
        context,
        rewarded: _rewarded,
        onUnlocked: () {
          // grantAdUnlock() was already awaited inside _UnlockAdDialogState.
          // Just show the explanation — no free-quota counting needed.
          if (_pendingExplanation != null && mounted) {
            _revealExplanation(_pendingExplanation!);
            _pendingExplanation = null;
          }
        },
      );
    }
  }

  // ====================== EXPLANATION (INLINE) ======================
  void _revealExplanation(String explanation) {
    final q = widget.sessions[currentSubjectIndex].questions[currentQuestionIndex];
    setState(() => _revealedExplanations.add(q));
  }

  int get _answeredTotal {
    int answered = 0;
    for (var s in widget.sessions) {
      answered +=
          s.questions.where((q) => q.selectedOptionIndex != null).length;
    }
    return answered;
  }

  int get _questionTotal {
    int total = 0;
    for (var s in widget.sessions) {
      total += s.questions.length;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final currentSession = widget.sessions[currentSubjectIndex];
    final currentQuestion = currentSession.questions[currentQuestionIndex];
    final hasAnswered = currentQuestion.selectedOptionIndex != null;
    final correctIndex = currentQuestion.correctAnswerIndex;
    final int answeredHere = currentSession.questions
        .where((q) => q.selectedOptionIndex != null)
        .length;
    final bool showAd = AdService.ready.value && !PurchaseService.instance.adsRemoved;

    final bool hasExplanation = hasAnswered &&
        currentQuestion.isCalculative &&
        currentQuestion.explanation != null;
    final bool explanationUnlocked =
        PurchaseService.instance.adsRemoved ||
            _revealedExplanations.contains(currentQuestion);

    return Scaffold(
      backgroundColor: JX.bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================== HEADER ======================
          QuizHeader(
            isPractice: true,
            secondsLeft: _start,
            onCalculator: () {
              showDialog(
                context: context,
                builder: (context) => const ExamCalculator(),
              );
            },
          ),

          // ====================== SUBJECT NAVIGATION CHIPS ======================
          const SizedBox(height: 16),
          SubjectChips(
            names: widget.sessions.map((s) => s.subjectName).toList(),
            activeIndex: currentSubjectIndex,
            onTap: (index) => setState(() {
              currentSubjectIndex = index;
              currentQuestionIndex = 0;
            }),
          ),

          // ====================== QUESTION HEADER + PROGRESS ======================
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 17.5, 20, 0),
            child: QuestionHeaderRow(
              index: currentQuestionIndex,
              total: currentSession.questions.length,
              subject: currentSession.subjectName,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10.5, 20, 0),
            child: QuizProgressBar(
              value: currentSession.questions.isEmpty
                  ? 0
                  : answeredHere / currentSession.questions.length,
            ),
          ),

          // ====================== MAIN QUESTION + OPTIONS ======================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  QuestionCard(
                    child: buildQuestionText(currentQuestion.questionText),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(currentQuestion.options.length, (index) {
                    final isSelected =
                        currentQuestion.selectedOptionIndex == index;
                    final isCorrect = index == correctIndex;
                    final isWrong = isSelected && !isCorrect;

                    OptionVisual visual = OptionVisual.idle;
                    if (hasAnswered) {
                      if (isCorrect) {
                        visual = OptionVisual.correct;
                      } else if (isWrong) {
                        visual = OptionVisual.wrong;
                      }
                    } else if (isSelected) {
                      visual = OptionVisual.selected;
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OptionTile(
                        label: optionLabel(index),
                        text: currentQuestion.options[index],
                        visual: visual,
                        onTap: hasAnswered ? null : () => _selectOption(index),
                      ),
                    );
                  }),
                  if (hasExplanation) ...[
                    const SizedBox(height: 2),
                    ExplanationCard(
                      explanation:
                          explanationUnlocked ? currentQuestion.explanation : null,
                      onTap: () =>
                          _handleExplanationTap(currentQuestion.explanation!),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // ====================== FOOTER ======================
          QuizFooter(
            hasAdBelow: showAd,
            canGoPrevious: currentQuestionIndex > 0,
            canGoNext:
                currentQuestionIndex < (currentSession.questions.length - 1),
            onPrevious: () => setState(() => currentQuestionIndex--),
            onNext: () => setState(() => currentQuestionIndex++),
            onSubmit: () => showConfirmDialog(),
          ),

          // ====================== BANNER AD ======================
          if (showAd)
            const AdStrip(height: 50, ad: BannerStrip()),
        ],
      ),
    );
  }

  Future<void> showConfirmDialog() async {
    final bool confirmed = await showFinishSheet(
      context,
      title: 'Finish practice?',
      answered: _answeredTotal,
      total: _questionTotal,
      secondsLeft: _start,
    );

    if (!confirmed || !mounted) return;

    if (!PurchaseService.instance.adsRemoved) {
      _showInterstitialAd();
    } else {
      submitExam();
    }
  }
}
