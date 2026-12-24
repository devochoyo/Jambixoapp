import 'dart:async';
import 'package:flutter/material.dart';
import 'package:unity_levelplay_mediation/unity_levelplay_mediation.dart';

/// Unity LevelPlay (ironSource) ads for Jambixo (Android).
class AdService {
  static const String appKey = '2aec94c45';

  // LevelPlay AD UNIT IDs (not the ironSource instance IDs).
  static const String bannerAdUnitId = 'wpg017jpl4yh7b6o';
  static const String interstitialAdUnitId = 'mrfpca58a5rzgp1n';
  static const String rewardedAdUnitId = 'r8028p2wxvlf12hv';

  /// Becomes true once the SDK has initialised. Ads load only after this.
  static final ValueNotifier<bool> ready = ValueNotifier(false);

  static Future<void> initialize() async {
    try {
      await LevelPlay.init(
        initRequest: LevelPlayInitRequest.builder(appKey).build(),
        initListener: _InitListener(),
      );
    } catch (e) {
      debugPrint('LevelPlay initialization failed: $e');
    }
  }
}

class _InitListener implements LevelPlayInitListener {
  @override
  void onInitSuccess(LevelPlayConfiguration configuration) {
    AdService.ready.value = true;
  }

  @override
  void onInitFailed(LevelPlayInitError error) {
    debugPrint('LevelPlay init failed: $error');
    Future.delayed(const Duration(seconds: 30), AdService.initialize);
  }
}

/// Loads, shows and reloads one interstitial.
class InterstitialController implements LevelPlayInterstitialAdListener {
  LevelPlayInterstitialAd? _ad;
  VoidCallback? _onDone;
  bool _disposed = false;

  void start() {
    if (AdService.ready.value) {
      _create();
    } else {
      AdService.ready.addListener(_create);
    }
  }

  void _create() {
    AdService.ready.removeListener(_create);
    if (_disposed || _ad != null) return;
    _ad = LevelPlayInterstitialAd(adUnitId: AdService.interstitialAdUnitId)
      ..setListener(this);
    _load();
  }

  void _load() {
    if (!_disposed) _ad?.loadAd();
  }

  /// Shows the ad if ready. [onDone] always runs exactly once.
  Future<void> show(VoidCallback onDone) async {
    final ad = _ad;
    if (ad == null || !await ad.isAdReady()) {
      onDone();
      return;
    }
    _onDone = onDone;
    await ad.showAd();
  }

  void _finish() {
    final done = _onDone;
    _onDone = null;
    done?.call();
  }

  void dispose() {
    _disposed = true;
    AdService.ready.removeListener(_create);
    _ad?.dispose();
  }

  @override
  void onAdClosed(LevelPlayAdInfo adInfo) {
    _finish();
    _load();
  }

  @override
  void onAdDisplayFailed(LevelPlayAdError error, LevelPlayAdInfo adInfo) {
    _finish();
    _load();
  }

  @override
  void onAdLoadFailed(LevelPlayAdError error) =>
      Future.delayed(const Duration(seconds: 15), _load);

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) {}
  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) {}
  @override
  void onAdClicked(LevelPlayAdInfo adInfo) {}
  @override
  void onAdInfoChanged(LevelPlayAdInfo adInfo) {}
}

/// Loads, shows and reloads one rewarded ad.
class RewardedController implements LevelPlayRewardedAdListener {
  LevelPlayRewardedAd? _ad;
  VoidCallback? _onReward;
  VoidCallback? _onShowFailed;
  bool _disposed = false;

  final ValueNotifier<bool> isLoaded = ValueNotifier(false);

  void start() {
    if (AdService.ready.value) {
      _create();
    } else {
      AdService.ready.addListener(_create);
    }
  }

  void _create() {
    AdService.ready.removeListener(_create);
    if (_disposed || _ad != null) return;
    _ad = LevelPlayRewardedAd(adUnitId: AdService.rewardedAdUnitId)
      ..setListener(this);
    _load();
  }

  void _load() {
    if (!_disposed) _ad?.loadAd();
  }

  Future<void> show({
    required VoidCallback onReward,
    required VoidCallback onFailed,
  }) async {
    final ad = _ad;
    if (ad == null || !await ad.isAdReady()) {
      onFailed();
      return;
    }
    _onReward = onReward;
    _onShowFailed = onFailed;
    isLoaded.value = false;
    await ad.showAd();
  }

  void dispose() {
    _disposed = true;
    AdService.ready.removeListener(_create);
    _ad?.dispose();
  }

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) {
    if (!_disposed) isLoaded.value = true;
  }

  @override
  void onAdLoadFailed(LevelPlayAdError error) {
    if (_disposed) return;
    isLoaded.value = false;
    Future.delayed(const Duration(seconds: 15), _load);
  }

  // The reward can arrive before or after the close event.
  @override
  void onAdRewarded(LevelPlayReward reward, LevelPlayAdInfo adInfo) {
    _onReward?.call();
    _onReward = null;
  }

  @override
  void onAdClosed(LevelPlayAdInfo adInfo) => _load();

  @override
  void onAdDisplayFailed(LevelPlayAdError error, LevelPlayAdInfo adInfo) {
    _onShowFailed?.call();
    _load();
  }

  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) {}
  @override
  void onAdClicked(LevelPlayAdInfo adInfo) {}
  @override
  void onAdInfoChanged(LevelPlayAdInfo adInfo) {}
}

/// Standard 320x50 banner.
class BannerStrip extends StatefulWidget {
  const BannerStrip({super.key});

  @override
  State<BannerStrip> createState() => _BannerStripState();
}

class _BannerStripState extends State<BannerStrip>
    implements LevelPlayBannerAdViewListener {
  final _key = GlobalKey<LevelPlayBannerAdViewState>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 50,
      child: LevelPlayBannerAdView(
        key: _key,
        adUnitId: AdService.bannerAdUnitId,
        adSize: LevelPlayAdSize.BANNER,
        listener: this,
        onPlatformViewCreated: () => _key.currentState?.loadAd(),
      ),
    );
  }

  @override
  void onAdLoadFailed(LevelPlayAdError error) =>
      debugPrint('Banner failed: $error');
  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) {}
  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) {}
  @override
  void onAdDisplayFailed(LevelPlayAdInfo adInfo, LevelPlayAdError error) {}
  @override
  void onAdClicked(LevelPlayAdInfo adInfo) {}
  @override
  void onAdExpanded(LevelPlayAdInfo adInfo) {}
  @override
  void onAdCollapsed(LevelPlayAdInfo adInfo) {}
  @override
  void onAdLeftApplication(LevelPlayAdInfo adInfo) {}
}
