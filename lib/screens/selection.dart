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

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text(
          "Subject Selection",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Chip(
              label: Text("${selected.length}/4",
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              backgroundColor: const Color(0xFF006837),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withAlpha(13),
                      blurRadius: 10,
                      offset: const Offset(0, 4))
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _filterSearch,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded, color: Colors.grey),
                  hintText: "Search your subjects...",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Available Subjects",
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blueGrey)),
            ),
          ),

          // Subjects List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredSubjects.length,
              itemBuilder: (context, index) {
                final sub = filteredSubjects[index];
                final isSelected = selected.contains(sub);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () => toggleSubject(sub),
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF006837).withAlpha(13)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF006837)
                              : Colors.transparent,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withAlpha(8),
                              blurRadius: 8,
                              offset: const Offset(0, 2))
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF006837)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _getIconForSubject(sub),
                              color: isSelected ? Colors.white : Colors.grey,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            sub,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              color: isSelected
                                  ? const Color(0xFF006837)
                                  : Colors.black87,
                            ),
                          ),
                          const Spacer(),
                          if (isSelected)
                            const Icon(Icons.check_circle,
                                color: Color(0xFF006837))
                          else
                            const Icon(Icons.add_circle_outline,
                                color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Bottom Action Area
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!canStart)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      "Select ${4 - selected.length} more subject${4 - selected.length > 1 ? 's' : ''} to proceed",
                      style: TextStyle(
                          color: Colors.orange.shade800,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006837),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    onPressed:
                        canStart ? () => _showModeSelectionDialog() : null,
                    child: const Text(
                      "CONTINUE TO EXAM",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void _showModeSelectionDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(40),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.school_rounded,
                  size: 48, color: Color(0xFF006837)),
              const SizedBox(height: 16),
              const Text(
                "Choose Exam Mode",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 8),
              Text(
                "How would you like to take this exam?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 32),
              _buildModeButton(
                title: "Exam Mode",
                subtitle: "Full timed exam with final result only",
                icon: Icons.timer_outlined,
                color: const Color(0xFF006837),
                onTap: () {
                  Navigator.pop(context);
                  _startExam(isPractice: false);
                },
              ),
              const SizedBox(height: 16),
              _buildModeButton(
                title: "Practice Mode",
                subtitle: "Instant feedback after each question",
                icon: Icons.check_circle_outline,
                color: const Color(0xFF00A86B),
                onTap: () {
                  Navigator.pop(context);
                  _startExam(isPractice: true);
                },
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel",
                    style: TextStyle(color: Colors.grey.shade600)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: color.withAlpha(80), width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: color.withAlpha(20), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style:
                          TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, color: color, size: 20),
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

  IconData _getIconForSubject(String name) {
    switch (name) {
      case "Physics":
        return Icons.bolt;
      case "Chemistry":
        return Icons.science;
      case "Biology":
        return Icons.biotech;
      case "Mathematics":
        return Icons.functions;
      case "Use of English":
        return Icons.menu_book;
      case "Economics":
        return Icons.pie_chart;
      case "Government":
        return Icons.account_balance;
      case "Geography":
        return Icons.public;
      case "Commerce":
        return Icons.store;
      case "CRS":
        return Icons.church;
      case "IRS":
        return Icons.mosque;
      case "Literature":
        return Icons.history_edu;
      case "Agricultural Science":
        return Icons.agriculture;
      default:
        return Icons.book;
    }
  }
}
