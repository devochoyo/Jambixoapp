import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
import '../subjects/english.dart';
import '../subjects/mathematics.dart';
import '../subjects/physics.dart';
import '../subjects/chemistry.dart';
import '../subjects/biology.dart';
import '../subjects/lekki-headmaster.dart';
import '../models/question.dart';
import '../subjects/economics.dart';
import '../subjects/government.dart';
import '../subjects/literature.dart';
import '../subjects/crs.dart';
import '../subjects/geography.dart';
import '../subjects/agric_science.dart';
import '../subjects/irs.dart';
import '../subjects/commerce.dart';
import '../models/exam_state.dart';
import 'exam.dart';
import 'practice.dart';
import '../analytics_service.dart';
import '../theme.dart';

class SelectionScreen extends StatefulWidget {
  const SelectionScreen({super.key});

  @override
  State<SelectionScreen> createState() => _SelectionScreenState();
}

class _SelectionScreenState extends State<SelectionScreen> {
  final List<String> availableSubjects = [
    "Physics",
    "Chemistry",
    "Biology",
    "The Lekki Headmaster",
    "Use of English",
    "Mathematics",
    "Economics",
    "Commerce",
    "Government",
    "Literature",
    "CRS",
    "IRS",
    "Geography",
    "Agricultural Science",
  ];

  List<String> filteredSubjects = [];
  final List<String> selected = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredSubjects = availableSubjects;
    AnalyticsService.logScreen('SelectionScreen');
  }

  void _filterSearch(String query) {
    setState(() {
      filteredSubjects = availableSubjects
          .where((s) => s.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void toggleSubject(String subject) {
    HapticFeedback.lightImpact();
    setState(() {
      if (selected.contains(subject)) {
        selected.remove(subject);
      } else {
        if (selected.length < 4) {
          selected.add(subject);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Maximum 4 subjects allowed")),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool canStart = selected.length == 4;
    final double extra = statusExtra(context);
    final double bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: JX.green,
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          // ====================== HEADER ======================
          Padding(
            padding: EdgeInsets.fromLTRB(24, 54.7 + extra, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        "Choose subjects",
                        style: jx(28, FontWeight.w800, Colors.white,
                            ls: -0.84, height: 1.2),
                      ),
                    ),
                    Container(
                      height: 32,
                      constraints: const BoxConstraints(minWidth: 53),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: JX.gold,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        "${selected.length}/4",
                        style: jx(17, FontWeight.w800, JX.green, ls: 0.2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  "Pick the 4 subjects you want to practise.",
                  style: jx(14, FontWeight.w500,
                      Colors.white.withOpacity(0.82),
                      ls: 0, height: 1.3),
                ),
                const SizedBox(height: 19.5),
                Row(
                  children: List.generate(4, (i) {
                    return Expanded(
                      child: Container(
                        height: 4.5,
                        margin: EdgeInsets.only(right: i == 3 ? 0 : 6),
                        decoration: BoxDecoration(
                          color: i < selected.length
                              ? JX.gold
                              : Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 25.3),
              ],
            ),
          ),

          // ====================== BODY PANEL ======================
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: JX.bg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 21, 20, 0),
                    child: Container(
                      height: 46.5,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: JX.border),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 16),
                          const Icon(Icons.search_rounded,
                              size: 22, color: JX.placeholder),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: _filterSearch,
                              style: jx(15, FontWeight.w500, JX.ink),
                              cursorColor: JX.green,
                              decoration: InputDecoration(
                                hintText: "Search subjects",
                                hintStyle: jx(
                                    15, FontWeight.w400, JX.placeholder),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                isDense: true,
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                      ),
                    ),
                  ),

                  // Subjects List
                  Expanded(
                    child: Stack(
                      children: [
                        ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 14.7, 20, 24),
                          itemCount: filteredSubjects.length,
                          itemBuilder: (context, index) {
                            final sub = filteredSubjects[index];
                            final isSelected = selected.contains(sub);
                            return _buildSubjectCard(sub, isSelected);
                          },
                        ),
                        // Soft fade above the bottom bar
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          height: 28,
                          child: IgnorePointer(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    JX.bg.withOpacity(0),
                                    JX.bg.withOpacity(0.95),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom Action Area
                  Container(
                    padding: EdgeInsets.fromLTRB(
                        24, 20, 24, 20 + clampD(bottomInset, 9, 40)),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(28)),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 20,
                          offset: Offset(0, -4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          canStart
                              ? "4 of 4 subjects selected"
                              : "Select ${4 - selected.length} more subject${4 - selected.length > 1 ? 's' : ''} to proceed",
                          style: jx(14, FontWeight.w600,
                              canStart ? JX.ok : JX.amber,
                              ls: -0.2, height: 1.3),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: canStart
                              ? BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: JX.green.withOpacity(0.22),
                                      blurRadius: 18,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                )
                              : null,
                          child: JXButton(
                            label: "Continue to exam",
                            height: 56,
                            radius: 18,
                            fontSize: 16.5,
                            letterSpacing: 0,
                            onPressed:
                                canStart ? () => _showModeSelectionDialog() : null,
                          ),
                        ),
                      ],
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

  Widget _buildSubjectCard(String sub, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => toggleSubject(sub),
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 62,
          padding: const EdgeInsets.fromLTRB(12, 0, 16, 0),
          decoration: BoxDecoration(
            color: isSelected ? JX.mint : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? JX.green : JX.border,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected ? JX.green : JX.tile,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getIconForSubject(sub),
                  color: isSelected ? Colors.white : const Color(0xFF5B7266),
                  size: 21,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: jx(16.5, FontWeight.w700,
                      isSelected ? JX.green : JX.ink,
                      ls: -0.4),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? JX.green : Colors.transparent,
                  border: isSelected
                      ? null
                      : Border.all(color: const Color(0xFFC5D2CA), width: 1.5),
                ),
                child: Icon(
                  isSelected ? Icons.check_rounded : Icons.add_rounded,
                  size: 17,
                  color: isSelected ? Colors.white : JX.placeholder,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showModeSelectionDialog() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      barrierColor: JX.scrim,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (sheetContext) {
        final double bottomInset = MediaQuery.of(sheetContext).padding.bottom;
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(24, 12, 24, 14 + clampD(bottomInset, 8, 40)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: JX.handle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 21.5),
                Image.asset(
                  'assets/logo_mark.png',
                  height: 46.5,
                  color: JX.green,
                  colorBlendMode: BlendMode.srcIn,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.school_rounded,
                        size: 44, color: JX.green);
                  },
                ),
                const SizedBox(height: 17.8),
                Text(
                  "Choose exam mode",
                  textAlign: TextAlign.center,
                  style:
                      jx(24, FontWeight.w800, const Color(0xFF0F1F16), ls: -0.9, height: 1.2),
                ),
                const SizedBox(height: 6),
                Text(
                  "How would you like to take this exam?",
                  textAlign: TextAlign.center,
                  style: jx(15, FontWeight.w500, const Color(0xFF5B7266),
                      ls: -0.15, height: 1.3),
                ),
                const SizedBox(height: 23),
                _buildModeButton(
                  title: "Exam mode",
                  subtitle: "Full timed exam with final result only",
                  icon: Icons.timer_outlined,
                  tileColor: const Color(0xFFEAF3ED),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _startExam(isPractice: false);
                  },
                ),
                const SizedBox(height: 12),
                _buildModeButton(
                  title: "Practice mode",
                  subtitle: "Instant feedback after each question",
                  icon: Icons.check_circle_outline_rounded,
                  tileColor: const Color(0xFFFCF0D2),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _startExam(isPractice: true);
                  },
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextButton(
                    onPressed: () => Navigator.pop(sheetContext),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: const Color(0xFF5B7266),
                    ),
                    child: Text(
                      "Cancel",
                      style: jx(15.5, FontWeight.w600, const Color(0xFF5B7266),
                          ls: -0.4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildModeButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color tileColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 97,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD5E3DA), width: 1.5),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: tileColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: JX.green, size: 27),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: jx(18, FontWeight.w800, const Color(0xFF0F1F16),
                        ls: -0.3, height: 1.2),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: jx(14, FontWeight.w500, const Color(0xFF5B7266),
                        ls: -0.3, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded, color: JX.green, size: 26),
          ],
        ),
      ),
    );
  }

  void _startExam({required bool isPractice}) {
    List<ExamSession> sessions = [];
    final random = Random();

    void addSubject(String name, List<Question> fullPool) {
      // Instead of shuffling the entire pool (which is slow and blocks UI thread),
      // we sample 40 unique indices from the pool.
      final int poolSize = fullPool.length;
      final int count = poolSize < 40 ? poolSize : 40;

      List<int> indices = List.generate(poolSize, (i) => i);
      List<Question> sampledQuestions = [];

      for (int i = 0; i < count; i++) {
        int randomIndex = i + random.nextInt(poolSize - i);
        int temp = indices[i];
        indices[i] = indices[randomIndex];
        indices[randomIndex] = temp;

        // Clone the question to avoid modifying the original pool's state
        final original = fullPool[indices[i]];
        sampledQuestions.add(Question(
          questionText: original.questionText,
          options: List<String>.from(original.options),
          correctAnswerIndex: original.correctAnswerIndex,
          isCalculative: original.isCalculative, // ← FIX: carry through
          explanation: original.explanation, // ← FIX: carry through
        )..selectedOptionIndex = null);
      }

      sessions.add(ExamSession(subjectName: name, questions: sampledQuestions));
    }

    for (var name in selected) {
      if (name == "Physics") addSubject(name, physicsQuestions);
      if (name == "Chemistry") addSubject(name, chemistryQuestions);
      if (name == "Biology") addSubject(name, biologyQuestions);
      if (name == "The Lekki Headmaster") addSubject(name, headmasterQuestions);
      if (name == "Use of English") addSubject(name, englishQuestions);
      if (name == "Mathematics") addSubject(name, mathQuestions);
      if (name == "Economics") addSubject(name, economicsQuestions);
      if (name == "Government") addSubject(name, governmentQuestions);
      if (name == "Literature") addSubject(name, literatureQuestions);
      if (name == "CRS") addSubject(name, crsQuestions);
      if (name == "Commerce") addSubject(name, commerceQuestions);
      if (name == "IRS") addSubject(name, irsQuestions);
      if (name == "Agricultural Science") addSubject(name, agricQuestions);
      if (name == "Geography") addSubject(name, geographyQuestions);
    }

    // ── Firebase Analytics ──────────────────────────────────────────────────
    final subjectsCopy = List<String>.from(selected);
    AnalyticsService.logSubjectsSelected(subjectsCopy);
    AnalyticsService.setFavoriteSubject(subjectsCopy.first);
    if (isPractice) {
      AnalyticsService.logPracticeStarted(subjectsCopy);
    } else {
      AnalyticsService.logExamStarted(subjectsCopy);
    }
    // ───────────────────────────────────────────────────────────────────────

    if (isPractice) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => PracticeScreen(sessions: sessions)));
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ExamScreen(sessions: sessions)));
    }
  }

  IconData _getIconForSubject(String name) => subjectIcon(name);
}
