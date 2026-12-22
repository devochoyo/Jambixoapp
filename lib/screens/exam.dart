import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../models/exam_state.dart';
import '../widgets/calculator.dart';
import 'results.dart';
import '../admob_service.dart';
import '../analytics_service.dart';
import '../purchase_service.dart';
import '../theme.dart';
import '../widgets/exam_ui.dart';

class ExamScreen extends StatefulWidget {
  final List<ExamSession> sessions;
  const ExamScreen({super.key, required this.sessions});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  int currentSubjectIndex = 0;
  int currentQuestionIndex = 0;
  late Timer _timer;
  int _start = 7200; // 2 hours in seconds
  final int _totalSeconds = 7200;

  // ====================== ADMOB VARIABLES ======================
  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  InterstitialAd? _interstitialAd;
  bool _isInterstitialLoaded = false;

  @override
  void initState() {
    super.initState();
    startTimer();
    AnalyticsService.logScreen('ExamScreen');

    // Only load ads if the user hasn't purchased "Remove Ads".
    if (!PurchaseService.instance.adsRemoved) {
      _loadInterstitialAd();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadBannerAd();
      });
    }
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
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
    super.dispose();
  }

  // ====================== ADMOB: LOAD BANNER ======================
  Future<void> _loadBannerAd() async {
    final size = await AdmobService.getAdaptiveBannerSize(context);
    if (size == null) return;

    _bannerAd = BannerAd(
      adUnitId: AdmobService.bannerAdUnitId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() => _isBannerLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          setState(() {
            _bannerAd = null;
            _isBannerLoaded = false;
          });
        },
      ),
    );

    await _bannerAd!.load();
  }

  // ====================== ADMOB: LOAD INTERSTITIAL ======================
  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: AdmobService.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          setState(() {
            _interstitialAd = ad;
            _isInterstitialLoaded = true;
          });
        },
        onAdFailedToLoad: (error) {
          setState(() {
            _interstitialAd = null;
            _isInterstitialLoaded = false;
          });
          Future.delayed(const Duration(seconds: 2), _loadInterstitialAd);
        },
      ),
    );
  }

  // ====================== SHOW INTERSTITIAL ======================
  void _showInterstitialAd() {
    if (_interstitialAd == null) {
      submitExam();
      return;
    }

    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        setState(() {
          _interstitialAd = null;
          _isInterstitialLoaded = false;
        });
        submitExam();
        _loadInterstitialAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        setState(() {
          _interstitialAd = null;
          _isInterstitialLoaded = false;
        });
        submitExam();
      },
    );

    _interstitialAd!.show();
  }

  void submitExam() {
    _timer.cancel();

    // ── Firebase Analytics: log exam completion ───────────────────────────
    int correctAnswers = 0;
    int totalQuestions = 0;
    final List<String> subjects = [];
    for (var s in widget.sessions) {
      subjects.add(s.subjectName);
      correctAnswers += s.questions
          .where((q) => q.selectedOptionIndex == q.correctAnswerIndex)
          .length;
      totalQuestions += s.questions.length;
    }
    final int elapsed = _totalSeconds - _start;
    AnalyticsService.logSessionCompleted(
      mode: 'exam',
      score: correctAnswers,
      total: totalQuestions,
      durationSeconds: elapsed,
      subjects: subjects,
    );
    // ────────────────────────────────────────────────────────────────────

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ResultsScreen(sessions: widget.sessions, isPractice: false),
      ),
    );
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
    final int answeredHere = currentSession.questions
        .where((q) => q.selectedOptionIndex != null)
        .length;
    final bool showAd = _isBannerLoaded && _bannerAd != null;

    return Scaffold(
      backgroundColor: JX.bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================== HEADER ======================
          QuizHeader(
            isPractice: false,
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
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OptionTile(
                        label: optionLabel(index),
                        text: currentQuestion.options[index],
                        visual: isSelected
                            ? OptionVisual.selected
                            : OptionVisual.idle,
                        onTap: () {
                          setState(
                              () => currentQuestion.selectedOptionIndex = index);
                        },
                      ),
                    );
                  }),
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
            AdStrip(
              height: _bannerAd!.size.height.toDouble(),
              ad: SizedBox(
                width: _bannerAd!.size.width.toDouble(),
                height: _bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: _bannerAd!),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> showConfirmDialog() async {
    final bool confirmed = await showFinishSheet(
      context,
      title: 'Finish exam?',
      answered: _answeredTotal,
      total: _questionTotal,
      secondsLeft: _start,
    );

    if (!confirmed || !mounted) return;

    if (!PurchaseService.instance.adsRemoved &&
        _isInterstitialLoaded &&
        _interstitialAd != null) {
      _showInterstitialAd();
    } else {
      submitExam();
    }
  }
}
