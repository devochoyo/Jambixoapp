import 'dart:async';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages the "Remove Ads" one-time purchase.
///
/// Key behaviours:
/// • Purchases are backed by Google Play's server-side entitlement, so they
///   survive device changes as long as the user is signed in to the same
///   Google account.
/// • The purchase status is also cached locally in SharedPreferences so the
///   app works offline after the first purchase.
/// • Call [PurchaseService.instance.initialize()] once in main() after
///   Firebase / LevelPlay init.
/// • Listen to [adsRemoved] to reactively hide/show ads anywhere in the app.
class PurchaseService {
  PurchaseService._();
  static final PurchaseService instance = PurchaseService._();

  // ── Product ID ─────────────────────────────────────────────────────────────
  // Create a one-time product in Google Play Console with exactly this ID.
  static const String _removeAdsProductId = 'remove_ads';
  static const String _prefKey = 'ads_removed';

  // ── State ───────────────────────────────────────────────────────────────────
  final _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  bool _adsRemoved = false;
  bool get adsRemoved => _adsRemoved;

  // Notifier so widgets can react without rebuilding the whole tree.
  final ValueNotifier<bool> adsRemovedNotifier = ValueNotifier(false);

  ProductDetails? _product;
  bool _storeAvailable = false;

  // ── Initialize ──────────────────────────────────────────────────────────────
  Future<void> initialize() async {
    // 1. Load cached value so ads are hidden immediately on relaunch.
    final prefs = await SharedPreferences.getInstance();
    _adsRemoved = prefs.getBool(_prefKey) ?? false;
    adsRemovedNotifier.value = _adsRemoved;

    // The store can be slow, so don't hold up app startup waiting for it.
    unawaited(_connectStore().catchError((Object e) {
      debugPrint('IAP setup failed: $e');
    }));
  }

  Future<void> _connectStore() async {
    // 2. Check store availability.
    _storeAvailable = await _iap.isAvailable();
    if (!_storeAvailable) return;

    // 3. Listen to the purchase stream (handles pending, restored & new purchases).
    _subscription = _iap.purchaseStream.listen(
      _handlePurchaseUpdates,
      onError: (e) => debugPrint('IAP stream error: $e'),
    );

    // 4. Load product details in the background.
    await _loadProduct();

    // 5. Restore previous purchases so cross-device entitlement works.
    await _iap.restorePurchases();
  }

  Future<void> _loadProduct() async {
    final response = await _iap.queryProductDetails({_removeAdsProductId});
    if (response.notFoundIDs.isNotEmpty) {
      debugPrint('IAP: product not found on store: ${response.notFoundIDs}');
    }
    if (response.productDetails.isNotEmpty) {
      _product = response.productDetails.first;
    }
  }

  // ── Purchase ────────────────────────────────────────────────────────────────
  /// Returns true if the purchase flow was started successfully.
  Future<bool> purchaseRemoveAds() async {
    if (!_storeAvailable) return false;
    if (_product == null) {
      await _loadProduct();
      if (_product == null) return false;
    }
    final param = PurchaseParam(productDetails: _product!);
    return _iap.buyNonConsumable(purchaseParam: param);
  }

  // ── Restore ─────────────────────────────────────────────────────────────────
  /// Explicitly restores purchases (e.g. user tapped "Restore").
  Future<void> restorePurchases() async {
    if (_storeAvailable) await _iap.restorePurchases();
  }

  // ── Handle updates ──────────────────────────────────────────────────────────
  void _handlePurchaseUpdates(List<PurchaseDetails> purchases) {
    for (final purchase in purchases) {
      if (purchase.productID != _removeAdsProductId) continue;

      switch (purchase.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          _unlock();
          if (purchase.pendingCompletePurchase) {
            _iap.completePurchase(purchase);
          }
          break;

        case PurchaseStatus.error:
          debugPrint('IAP error: ${purchase.error}');
          break;

        case PurchaseStatus.canceled:
          debugPrint('IAP: purchase cancelled by user');
          break;

        case PurchaseStatus.pending:
          debugPrint('IAP: purchase pending');
          break;
      }
    }
  }

  Future<void> _unlock() async {
    _adsRemoved = true;
    adsRemovedNotifier.value = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefKey, true);
    debugPrint('IAP: ads removed, cache saved');
  }

  // ── Price helper ─────────────────────────────────────────────────────────────
  String get priceString => _product?.price ?? '...';

  // ── Dispose ──────────────────────────────────────────────────────────────────
  void dispose() {
    _subscription?.cancel();
  }
}
