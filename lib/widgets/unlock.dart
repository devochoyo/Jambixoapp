import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ExplanationAccessManager  –  persisted via shared_preferences
//
// Rules:
//   • First [freeLimit] explanations per day are free.
//   • After that the user watches ONE rewarded ad which unlocks UNLIMITED
//     explanations for the rest of the 24-hour window.
//   • The 24-hour window is anchored to the timestamp stored on disk, so
//     closing and reopening the app never resets the counters early.
// ─────────────────────────────────────────────────────────────────────────────

class ExplanationAccessManager {
  ExplanationAccessManager._(); // non-instantiable

  static const int freeLimit = 5;

  // SharedPreferences keys
  static const _kWindowStart = 'expl_window_start_ms';
  static const _kFreeViewed = 'expl_free_viewed';
  static const _kAdUnlocked = 'expl_ad_unlocked';

  // In-memory cache (loaded once per app session via init())
  static int _freeViewedCount = 0;
  static bool _adUnlockedToday = false;
  static DateTime? _windowStart;
  static bool _initialised = false;

  // ── initialisation ──────────────────────────────────────────────────────────

  /// Must be called once at app start (e.g. in main() or initState of your
  /// root widget) before any other method is used.
  static Future<void> init() async {
    if (_initialised) return;
    final prefs = await SharedPreferences.getInstance();

    final windowMs = prefs.getInt(_kWindowStart);
    if (windowMs != null) {
      _windowStart = DateTime.fromMillisecondsSinceEpoch(windowMs);
    }
    _freeViewedCount = prefs.getInt(_kFreeViewed) ?? 0;
    _adUnlockedToday = prefs.getBool(_kAdUnlocked) ?? false;

    _maybeReset(prefs); // apply 24-hour expiry immediately on load
    _initialised = true;
  }

  // ── private helpers ─────────────────────────────────────────────────────────

  static void _maybeReset(SharedPreferences prefs) {
    if (_windowStart == null) return;
    if (DateTime.now().difference(_windowStart!) >= const Duration(hours: 24)) {
      _windowStart = null;
      _freeViewedCount = 0;
      _adUnlockedToday = false;
      prefs.remove(_kWindowStart);
      prefs.remove(_kFreeViewed);
      prefs.remove(_kAdUnlocked);
    }
  }

  static Future<void> _checkReset() async {
    final prefs = await SharedPreferences.getInstance();
    _maybeReset(prefs);
  }

  static Future<void> _ensureWindow() async {
    if (_windowStart != null) return;
    _windowStart = DateTime.now();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kWindowStart, _windowStart!.millisecondsSinceEpoch);
  }

  // ── public API ──────────────────────────────────────────────────────────────

  /// Call this on every app start so the in-memory state is fresh.
  /// Alias for [init] — safe to call multiple times.
  static Future<void> refresh() => init();

  /// True when the user may view an explanation without watching an ad.
  static bool get hasAccess {
    if (_adUnlockedToday) return true;
    return _freeViewedCount < freeLimit;
  }

  /// True when the unlock widget must be shown.
  static bool get needsUnlock => !hasAccess;

  /// True when the user already unlocked via ad in the current window.
  static bool get adUnlockedToday => _adUnlockedToday;

  /// How many free views the user has left today.
  static int get freeViewsRemaining =>
      _freeViewedCount < freeLimit ? freeLimit - _freeViewedCount : 0;

  /// Call every time a FREE explanation is shown (not ad-unlocked ones).
  static Future<void> recordFreeView() async {
    await _checkReset();
    await _ensureWindow();
    _freeViewedCount++;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kFreeViewed, _freeViewedCount);
  }

  /// Call when a rewarded ad completes successfully.
  /// Unlocks unlimited explanations for the rest of the 24-hour window.
  static Future<void> grantAdUnlock() async {
    await _checkReset();
    await _ensureWindow();
    _adUnlockedToday = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kAdUnlocked, true);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// No-internet bottom sheet
// ─────────────────────────────────────────────────────────────────────────────

void showNoInternetDialog(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const _NoInternetSheet(),
  );
}

class _NoInternetSheet extends StatelessWidget {
  const _NoInternetSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.wifi_off_rounded,
                color: Color(0xFFF57C00), size: 38),
          ),
          const SizedBox(height: 20),
          const Text(
            "No Internet Connection",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827)),
          ),
          const SizedBox(height: 10),
          const Text(
            "Connect to the internet to unlock the explanation by watching a short ad.",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 14.5, color: Color(0xFF6B7280), height: 1.55),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D4D2B),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text("OK, Got it",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Unlock Ad Dialog  –  StatefulWidget so it reacts when the ad finishes loading
// ─────────────────────────────────────────────────────────────────────────────

/// Shows the unlock dialog and waits for the user to act.
/// [rewardedAdLoader] is called each time the dialog needs a fresh ad check.
Future<void> showUnlockAdDialog(
  BuildContext context, {
  required RewardedAd? rewardedAd,
  required VoidCallback onUnlocked,
  required VoidCallback onAdConsumed,
}) async {
  await showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => _UnlockAdDialog(
      rewardedAd: rewardedAd,
      onUnlocked: onUnlocked,
      onAdConsumed: onAdConsumed,
    ),
  );
}

class _UnlockAdDialog extends StatefulWidget {
  final RewardedAd? rewardedAd;
  final VoidCallback onUnlocked;
  final VoidCallback onAdConsumed;

  const _UnlockAdDialog({
    required this.rewardedAd,
    required this.onUnlocked,
    required this.onAdConsumed,
  });

  @override
  State<_UnlockAdDialog> createState() => _UnlockAdDialogState();
}

class _UnlockAdDialogState extends State<_UnlockAdDialog> {
  // We track a local copy so we can update the button when the ad arrives.
  RewardedAd? _ad;

  @override
  void initState() {
    super.initState();
    _ad = widget.rewardedAd;
  }

  @override
  void didUpdateWidget(_UnlockAdDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.rewardedAd != oldWidget.rewardedAd) {
      setState(() => _ad = widget.rewardedAd);
    }
  }

  void _watchAd() {
    if (_ad == null) return;

    _ad!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        widget.onAdConsumed();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        widget.onAdConsumed();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Couldn't show the ad. Please try again."),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      },
    );

    _ad!.show(
      onUserEarnedReward: (_, reward) async {
        await ExplanationAccessManager.grantAdUnlock();
        if (mounted) Navigator.of(context).pop();
        widget.onUnlocked();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final tSize = width * 0.035;
    final btnTS = width * 0.04;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Container(
        width: width > 600 ? 420.0 : width,
        padding: EdgeInsets.all(width * 0.05),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              height: (width * 0.18).clamp(65, 85),
              width: (width * 0.18).clamp(65, 85),
              decoration: BoxDecoration(
                color: const Color(0xFFE8FFF0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.lock_open_rounded,
                color: const Color(0xFF16A34A),
                size: (width * 0.09).clamp(30, 40),
              ),
            ),

            SizedBox(height: width * 0.045),

            // Title
            Text(
              "Unlock Explanation",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: (width * 0.055).clamp(20, 26),
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),

            SizedBox(height: width * 0.015),

            // Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(20),
                border:
                    Border.all(color: const Color(0xFF16A34A).withOpacity(0.3)),
              ),
              child: Text(
                "You've used all ${ExplanationAccessManager.freeLimit} free explanations for today",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: tSize.clamp(11, 13),
                  color: const Color(0xFF16A34A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            SizedBox(height: width * 0.03),

            // Subtitle
            Text(
              "Watch a short ad to unlock unlimited explanations for today.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: tSize.clamp(13, 16),
                color: const Color(0xFF6B7280),
                height: 1.5,
              ),
            ),

            SizedBox(height: width * 0.06),

            // Watch Ad button  –  shows a spinner while ad is loading
            SizedBox(
              width: double.infinity,
              height: (width * 0.14).clamp(48.0, 58.0),
              child: ElevatedButton.icon(
                onPressed: _ad != null ? _watchAd : null,
                icon: _ad == null
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white70,
                        ),
                      )
                    : const Icon(Icons.play_circle_fill_rounded),
                label: Text(
                  _ad != null ? "Watch Ad" : "Loading Ad…",
                  style: TextStyle(
                    fontSize: btnTS.clamp(15, 18),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: const Color(0xFF16A34A),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor:
                      const Color(0xFF16A34A).withOpacity(0.4),
                  disabledForegroundColor: Colors.white70,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18)),
                ),
              ),
            ),

            SizedBox(height: width * 0.025),

            // Maybe later
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Maybe later",
                style: TextStyle(
                  fontSize: tSize.clamp(12, 14),
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Internet check
// ─────────────────────────────────────────────────────────────────────────────

Future<bool> hasInternetConnection() async {
  try {
    final result = await InternetAddress.lookup('google.com')
        .timeout(const Duration(seconds: 5));
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } catch (_) {
    return false;
  }
}
