import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../models/exam_state.dart';
import '../widgets/calculator.dart';
import '../widgets/unlock.dart';
import 'results.dart';
import '../admob_service.dart';
import '../purchase_service.dart';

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

  // ====================== ADMOB VARIABLES ======================
  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  InterstitialAd? _interstitialAd;
  bool _isInterstitialLoaded = false;

  // ====================== REWARDED AD (for explanations) ======================
  RewardedAd? _rewardedAd;

  // Explanation to show once the user earns the reward
  String? _pendingExplanation;

  @override
  void initState() {
    super.initState();
    startTimer();
    ExplanationAccessManager.init(); // load persisted explanation quota

    // Only load ads if the user hasn't purchased "Remove Ads".
    if (!PurchaseService.instance.adsRemoved) {
      _loadInterstitialAd();
      _loadRewardedAd();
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
    _rewardedAd?.dispose();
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

  // ====================== ADMOB: LOAD REWARDED (for explanations) ======================
  void _loadRewardedAd() {
    RewardedAd.load(
      adUnitId: AdmobService.rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          setState(() {
            _rewardedAd = ad;
          });
        },
        onAdFailedToLoad: (error) {
          setState(() {
            _rewardedAd = null;
          });
          Future.delayed(const Duration(seconds: 5), _loadRewardedAd);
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
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultsScreen(sessions: widget.sessions),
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

  // Helper to convert index to A, B, C, D label
  String _optionLabel(int index) {
    const labels = ['A', 'B', 'C', 'D'];
    return index < labels.length ? labels[index] : '${index + 1}';
  }

  // ====================== EXPLANATION ACCESS GATE ======================
  Future<void> _handleExplanationTap(String explanation) async {
    // Premium users have "Remove Ads" — skip all quota checks entirely.
    if (PurchaseService.instance.adsRemoved) {
      _showExplanationDialog(explanation);
      return;
    }

    // Reload persisted state in case the 24-hour window just expired.
    await ExplanationAccessManager.refresh();

    if (!ExplanationAccessManager.needsUnlock) {
      // Tick the free counter only while the ad unlock hasn't been granted yet.
      if (!ExplanationAccessManager.adUnlockedToday) {
        await ExplanationAccessManager.recordFreeView();
      }
      if (mounted) _showExplanationDialog(explanation);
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
        rewardedAd: _rewardedAd,
        onUnlocked: () {
          // grantAdUnlock() was already awaited inside _UnlockAdDialogState.
          // Just show the explanation — no free-quota counting needed.
          if (_pendingExplanation != null && mounted) {
            _showExplanationDialog(_pendingExplanation!);
            _pendingExplanation = null;
          }
        },
        onAdConsumed: () {
          // Ad was dismissed (watched or skipped); reload for next session.
          setState(() => _rewardedAd = null);
          _loadRewardedAd();
        },
      );
    }
  }

  // ====================== EXPLANATION DIALOG ======================
  void _showExplanationDialog(String explanation) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Color(0xFF004D26), Color(0xFF006837)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 12, 0),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb_rounded,
                        color: Colors.amber, size: 24),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        "Step-by-Step Solution",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Divider(color: Colors.white24, height: 1),
              // Body
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Text(
                      explanation,
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.75,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
              // Close button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF006837),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Got it!",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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
    final hasAnswered = currentQuestion.selectedOptionIndex != null;
    final correctIndex = currentQuestion.correctAnswerIndex;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF006837),
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Column(
          children: [
            const Text("Practice Mode",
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 0),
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
                  // Question text card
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

                  // ====================== EXPLANATION BUTTON ======================
                  if (hasAnswered &&
                      currentQuestion.isCalculative &&
                      currentQuestion.explanation != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () => _handleExplanationTap(
                              currentQuestion.explanation!),
                          icon: const Icon(Icons.menu_book_rounded, size: 16),
                          label: const Text("Explanation"),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF006837),
                            backgroundColor:
                                const Color(0xFF006837).withOpacity(0.08),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: const BorderSide(
                                  color: Color(0xFF006837), width: 1),
                            ),
                            textStyle: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 14),

                  // Options list
                  ...List.generate(currentQuestion.options.length, (index) {
                    final isSelected =
                        currentQuestion.selectedOptionIndex == index;
                    final isCorrect = index == correctIndex;
                    final isWrong = isSelected && !isCorrect;

                    // Colors
                    Color borderColor = const Color(0xFFDDDDDD);
                    Color bgColor = Colors.white;
                    Color labelBgColor = const Color(0xFFF0F0F0);
                    Color labelTextColor = const Color(0xFF555555);
                    Color optionTextColor = const Color(0xFF1A1A1A);

                    if (hasAnswered) {
                      if (isCorrect) {
                        borderColor = Colors.green;
                        bgColor = Colors.green.withOpacity(0.08);
                        labelBgColor = Colors.green;
                        labelTextColor = Colors.white;
                        optionTextColor = Colors.green.shade800;
                      } else if (isWrong) {
                        borderColor = Colors.red;
                        bgColor = Colors.red.withOpacity(0.08);
                        labelBgColor = Colors.red;
                        labelTextColor = Colors.white;
                        optionTextColor = Colors.red.shade800;
                      }
                    } else if (isSelected) {
                      borderColor = const Color(0xFF006837);
                      bgColor = const Color(0xFF006837).withOpacity(0.06);
                      labelBgColor = const Color(0xFF006837);
                      labelTextColor = Colors.white;
                    }

                    return GestureDetector(
                      onTap: hasAnswered ? null : () => _selectOption(index),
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
                            width: hasAnswered && (isCorrect || isWrong)
                                ? 2.0
                                : 1.5,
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
                            // A / B / C / D label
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
                            // Option text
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
                            // Feedback icon
                            if (hasAnswered && (isCorrect || isWrong))
                              Padding(
                                padding: const EdgeInsets.only(left: 8, top: 2),
                                child: Icon(
                                  isCorrect ? Icons.check_circle : Icons.cancel,
                                  color: isCorrect ? Colors.green : Colors.red,
                                  size: 24,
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

  // ====================== CONFIRM DIALOG + INTERSTITIAL ======================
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
          Text("Finish Practice?"),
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
