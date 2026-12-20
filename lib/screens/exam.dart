import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../models/exam_state.dart';
import '../widgets/calculator.dart';
import 'results.dart';
import '../admob_service.dart';
import '../analytics_service.dart';
import '../purchase_service.dart';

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

  String formatTime(int seconds) {
    int h = seconds ~/ 3600;
    int m = (seconds % 3600) ~/ 60;
    int s = seconds % 60;
    return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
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
        builder: (context) => ResultsScreen(sessions: widget.sessions),
      ),
    );
  }

  String _optionLabel(int index) {
    const labels = ['A', 'B', 'C', 'D'];
    return index < labels.length ? labels[index] : '${index + 1}';
  }

  /// Renders question text with underlined words/letters.
  ///
  /// Handles three patterns:
  /// 1. **word**  → underline that word (explicit marker)
  /// 2. "underlined letter: word"  → underline the whole word after the colon
  /// 3. "underlined word: Sentence ends with targetword."
  ///    → underline the last word of the sentence after the colon
  Widget _buildQuestionText(String text,
      {Color textColor = const Color(0xFF1A1A1A)}) {
    String processed = text;

    // Pattern 1 – handle "underlined letter: word" and "underlined word: sentence."
    // where the word after the colon (for letter) or the last word of the sentence
    // (for word) needs underlining — only when no ** markers are present.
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

        // Determine if this is a "letter" type (underline whole word) or
        // "word" type (underline last word of the sentence).
        final isLetterType =
            RegExp(r'underlined letters?:', caseSensitive: false)
                .hasMatch(processed);

        if (isLetterType) {
          // The entire afterColon text is the word to underline.
          final spans = [
            TextSpan(text: prefix),
            TextSpan(
              text: afterColon,
              style: const TextStyle(decoration: TextDecoration.underline),
            ),
          ];
          return RichText(
            text: TextSpan(
              style: TextStyle(
                  fontSize: 15.5,
                  height: 1.5,
                  color: textColor,
                  fontWeight: FontWeight.w500),
              children: spans,
            ),
          );
        } else {
          // Underline the last word (before optional punctuation) of the sentence.
          final lastWordPattern =
              RegExp(r'^(.*\s)(\S+?)([.!?]*)$', dotAll: true);
          final lm = lastWordPattern.firstMatch(afterColon);
          if (lm != null) {
            final spans = [
              TextSpan(text: prefix + lm.group(1)!),
              TextSpan(
                text: lm.group(2),
                style: const TextStyle(decoration: TextDecoration.underline),
              ),
              TextSpan(text: lm.group(3)),
            ];
            return RichText(
              text: TextSpan(
                style: TextStyle(
                    fontSize: 15.5,
                    height: 1.5,
                    color: textColor,
                    fontWeight: FontWeight.w500),
                children: spans,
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
      spans.add(TextSpan(
        text: match.group(1),
        style: const TextStyle(decoration: TextDecoration.underline),
      ));
      lastEnd = match.end;
    }
    if (lastEnd < processed.length) {
      spans.add(TextSpan(text: processed.substring(lastEnd)));
    }

    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: 15.5,
          height: 1.5,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
        children: spans.isEmpty ? [TextSpan(text: processed)] : spans,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentSession = widget.sessions[currentSubjectIndex];
    final currentQuestion = currentSession.questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF006837),
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Column(
          children: [
            const Text("Exam Mode",
                style: TextStyle(color: Colors.white, fontSize: 16)),
            Text("Time Left: ${formatTime(_start)}",
                style: const TextStyle(color: Colors.white, fontSize: 14)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calculate_outlined, color: Colors.white),
            tooltip: 'Open Calculator',
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const ExamCalculator(),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================== SUBJECT NAVIGATION CHIPS ======================
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              height: 34,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.sessions.length,
                itemBuilder: (context, index) {
                  final bool isActive = currentSubjectIndex == index;
                  return GestureDetector(
                    onTap: () => setState(() {
                      currentSubjectIndex = index;
                      currentQuestionIndex = 0;
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isActive
                            ? const Color(0xFF006837)
                            : Colors.transparent,
                        border: Border.all(
                          color: const Color(0xFF006837),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Text(
                        widget.sessions[index].subjectName,
                        style: TextStyle(
                          color:
                              isActive ? Colors.white : const Color(0xFF006837),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ====================== QUESTION HEADER ======================
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Question ${currentQuestionIndex + 1} / ${currentSession.questions.length}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF333333),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF006837).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    currentSession.subjectName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xFF006837),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, thickness: 1, color: Color(0xFFE0E0E0)),

          // ====================== MAIN QUESTION + OPTIONS ======================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: _buildQuestionText(currentQuestion.questionText),
                  ),
                  const SizedBox(height: 14),
                  ...List.generate(currentQuestion.options.length, (index) {
                    final isSelected =
                        currentQuestion.selectedOptionIndex == index;

                    Color borderColor = isSelected
                        ? const Color(0xFF006837)
                        : const Color(0xFFDDDDDD);
                    Color bgColor = isSelected
                        ? const Color(0xFF006837).withOpacity(0.06)
                        : Colors.white;
                    Color labelBgColor = isSelected
                        ? const Color(0xFF006837)
                        : const Color(0xFFF0F0F0);
                    Color labelTextColor =
                        isSelected ? Colors.white : const Color(0xFF555555);
                    Color optionTextColor = isSelected
                        ? const Color(0xFF006837)
                        : const Color(0xFF1A1A1A);

                    return GestureDetector(
                      onTap: () {
                        setState(
                            () => currentQuestion.selectedOptionIndex = index);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: borderColor,
                            width: isSelected ? 2.0 : 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: labelBgColor,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                _optionLabel(index),
                                style: TextStyle(
                                  color: labelTextColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Text(
                                  currentQuestion.options[index],
                                  style: TextStyle(
                                    fontSize: 15,
                                    height: 1.4,
                                    fontWeight: FontWeight.w500,
                                    color: optionTextColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          // ====================== NAVIGATION BUTTONS ======================
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: currentQuestionIndex > 0
                        ? () => setState(() => currentQuestionIndex--)
                        : null,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF006837)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text(
                      "Previous",
                      style: TextStyle(
                          color: Color(0xFF006837),
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentQuestionIndex <
                            (currentSession.questions.length - 1)
                        ? () => setState(() => currentQuestionIndex++)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006837),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text(
                      "Next",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ====================== SUBMIT BUTTON ======================
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 12, top: 4),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006837),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => showConfirmDialog(),
                child: const Text(
                  "Submit Exam",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
              ),
            ),
          ),

          // ====================== BANNER AD ======================
          if (_isBannerLoaded && _bannerAd != null)
            Container(
              alignment: Alignment.center,
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
    );
  }

  void showConfirmDialog() {
    int answered = 0;
    int totalQuestions = 0;
    for (var s in widget.sessions) {
      answered +=
          s.questions.where((q) => q.selectedOptionIndex != null).length;
      totalQuestions += s.questions.length;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(children: [
          Icon(Icons.warning, color: Colors.orange),
          SizedBox(width: 8),
          Text("Finish Exam?"),
        ]),
        content: Text(
            "Are you sure you want to submit?\nYou have answered $answered/$totalQuestions questions."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF006837)),
            onPressed: () {
              Navigator.pop(context);
              if (!PurchaseService.instance.adsRemoved &&
                  _isInterstitialLoaded &&
                  _interstitialAd != null) {
                _showInterstitialAd();
              } else {
                submitExam();
              }
            },
            child: const Text("Yes, Submit",
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
