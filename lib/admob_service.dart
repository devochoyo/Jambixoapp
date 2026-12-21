import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdmobService {
  static const String bannerAdUnitId = 'ca-app-pub-2235213111149610/7546177743';

  static const String interstitialAdUnitId =
      'ca-app-pub-2235213111149610/4181647809';

  static const String rewardedAdUnitId =
      'ca-app-pub-2235213111149610/4753006797';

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
