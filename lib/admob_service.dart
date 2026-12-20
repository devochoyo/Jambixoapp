import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdmobService {
  static const String bannerAdUnitId = 'ca-app-pub-5306468694720525/5533429321';

  static const String interstitialAdUnitId =
      'ca-app-pub-5306468694720525/6326535192';

  // TODO: Replace with your real rewarded ad unit ID from AdMob console
  static const String rewardedAdUnitId =
      'ca-app-pub-5306468694720525/9056661736';

  static Future<void> initialize() async {
    try {
      await MobileAds.instance.initialize();
    } catch (e) {
      debugPrint("AdMob initialization failed: $e");
    }
  }

  static Future<AdSize?> getAdaptiveBannerSize(BuildContext context) async {
    try {
      final width = MediaQuery.of(context).size.width.truncate();
      final AdSize? adaptiveSize =
          await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(width);
      return adaptiveSize ?? AdSize.banner; // fallback to standard 320x50
    } catch (e) {
      debugPrint('AdMob: failed to get banner size: $e');
      return AdSize.banner;
    }
  }
}
