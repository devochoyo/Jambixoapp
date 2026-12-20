import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/exam_state.dart';

class ResultsScreen extends StatelessWidget {
  final List<ExamSession> sessions;
  const ResultsScreen({super.key, required this.sessions});

  @override
  Widget build(BuildContext context) {
    final examState = ExamState(selectedSessions: sessions);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Performance Summary",
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF006837),
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: const BoxDecoration(
                color: Color(0xFF006837),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    "OVERALL SCORE",
                    style: GoogleFonts.lato(
                      color: Colors.white70,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${examState.finalScore.toInt()}",
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 80,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    "OUT OF 400",
                    style: TextStyle(
                        color: Colors.white60, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Review by Subject",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
              ),
            ),

            // Subject Breakdown with Question Review
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: sessions.map((session) {
                  int correctCount = session.questions
                      .where(
                          (q) => q.selectedOptionIndex == q.correctAnswerIndex)
                      .length;
                  double subjectScore = correctCount * 2.5;

                  return Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    clipBehavior: Clip
                        .antiAlias, // Ensures internal children don't bleed out
                    child: ExpansionTile(
                      backgroundColor: Colors.white,
                      collapsedBackgroundColor: Colors.white,
                      shape:
                          const RoundedRectangleBorder(side: BorderSide.none),
                      title: Text(
                        session.subjectName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF006837),
                        ),
                      ),
                      subtitle: Text(
                          "$correctCount / ${session.questions.length} Correct"),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF006837).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${subjectScore.toInt()}/100",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF006837),
                          ),
                        ),
                      ),
                      children: [
                        const Divider(height: 1),
                        // List of Questions inside the Subject Card
                        ...session.questions.map((q) {
                          bool isCorrect =
                              q.selectedOptionIndex == q.correctAnswerIndex;
                          bool isUnanswered = q.selectedOptionIndex == null;

                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border(
                                  bottom:
                                      BorderSide(color: Colors.grey.shade100)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      isUnanswered
                                          ? Icons.help_outline
                                          : (isCorrect
                                              ? Icons.check_circle
                                              : Icons.cancel),
                                      color: isUnanswered
                                          ? Colors.orange
                                          : (isCorrect
                                              ? Colors.green
                                              : Colors.red),
                                      size: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        q.questionText,
                                        style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.only(left: 30),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Your Answer: ${isUnanswered ? 'Skipped' : q.options[q.selectedOptionIndex!]}",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: isCorrect
                                              ? Colors.green
                                              : Colors.red,
                                          fontWeight: isCorrect
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                      if (!isCorrect)
                                        Text(
                                          "Correct Answer: ${q.options[q.correctAnswerIndex]}",
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006837),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Back to Dashboard",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
