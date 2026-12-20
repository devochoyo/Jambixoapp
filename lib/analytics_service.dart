import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

class AnalyticsService {
  static final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  /// Attach this observer to MaterialApp.navigatorObservers so every
  /// screen transition is automatically logged as a screen_view event.
  static FirebaseAnalyticsObserver get observer =>
      FirebaseAnalyticsObserver(analytics: _analytics);

  // ── Screen tracking ──────────────────────────────────────────────────────

  static Future<void> logScreen(String screenName) async {
    try {
      await _analytics.logScreenView(screenName: screenName);
    } catch (e) {
      debugPrint('Analytics logScreen error: $e');
    }
  }

  // ── Subject selection ────────────────────────────────────────────────────

  static Future<void> logSubjectsSelected(List<String> subjects) async {
    try {
      await _analytics.logEvent(
        name: 'subjects_selected',
        parameters: {
          'subject_count': subjects.length,
          'subjects': subjects.join(','),
        },
      );
    } catch (e) {
      debugPrint('Analytics logSubjectsSelected error: $e');
    }
  }

  // ── Exam / practice start ────────────────────────────────────────────────

  static Future<void> logExamStarted(List<String> subjects) async {
    try {
      await _analytics.logEvent(
        name: 'exam_started',
        parameters: {
          'subjects': subjects.join(','),
          'mode': 'exam',
        },
      );
    } catch (e) {
      debugPrint('Analytics logExamStarted error: $e');
    }
  }

  static Future<void> logPracticeStarted(List<String> subjects) async {
    try {
      await _analytics.logEvent(
        name: 'practice_started',
        parameters: {
          'subjects': subjects.join(','),
          'mode': 'practice',
        },
      );
    } catch (e) {
      debugPrint('Analytics logPracticeStarted error: $e');
    }
  }

  // ── Session completed ────────────────────────────────────────────────────

  static Future<void> logSessionCompleted({
    required String mode, // 'exam' or 'practice'
    required int score, // raw correct answers
    required int total, // total questions
    required int durationSeconds,
    required List<String> subjects,
  }) async {
    try {
      final int pct = total > 0 ? ((score / total) * 100).round() : 0;
      await _analytics.logEvent(
        name: 'session_completed',
        parameters: {
          'mode': mode,
          'score': score,
          'total': total,
          'percentage': pct,
          'duration_seconds': durationSeconds,
          'subjects': subjects.join(','),
        },
      );
    } catch (e) {
      debugPrint('Analytics logSessionCompleted error: $e');
    }
  }

  // ── User properties ──────────────────────────────────────────────────────

  static Future<void> setFavoriteSubject(String subject) async {
    try {
      await _analytics.setUserProperty(
        name: 'favorite_subject',
        value: subject,
      );
    } catch (e) {
      debugPrint('Analytics setFavoriteSubject error: $e');
    }
  }
}
