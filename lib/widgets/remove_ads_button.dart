import 'package:flutter/material.dart';
import '../purchase_service.dart';
import '../theme.dart';

/// "Remove ads" pill shown on the welcome screen. Tapping it opens the
/// one-time purchase bottom sheet. Once purchased it turns into a small
/// "Ads removed" badge.
class RemoveAdsButton extends StatefulWidget {
  const RemoveAdsButton({super.key});

  @override
  State<RemoveAdsButton> createState() => _RemoveAdsButtonState();
}

class _RemoveAdsButtonState extends State<RemoveAdsButton> {
  bool _isPurchasing = false;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: PurchaseService.instance.adsRemovedNotifier,
      builder: (context, adsRemoved, _) {
        if (adsRemoved) {
          return Container(
            height: 35,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: JX.gold.withOpacity(0.16),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: JX.gold.withOpacity(0.35)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.workspace_premium_rounded,
                    color: JX.gold, size: 16),
                const SizedBox(width: 6),
                Text(
                  'Ads removed',
                  style: jx(13, FontWeight.w700, JX.gold, ls: -0.2),
                ),
              ],
            ),
          );
        }

        if (_isPurchasing) {
          return const SizedBox(
            width: 35,
            height: 35,
            child: Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: JX.gold,
                ),
              ),
            ),
          );
        }

        return Material(
          color: JX.gold,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: _showPurchaseSheet,
            child: Container(
              height: 35,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              child: Text(
                'Remove ads',
                style: jx(13.5, FontWeight.w700, JX.green, ls: -0.2),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        content: Text(message),
      ),
    );
  }

  Future<void> _restore(BuildContext sheetContext) async {
    Navigator.pop(sheetContext);

    await PurchaseService.instance.restorePurchases();

    if (mounted && !PurchaseService.instance.adsRemoved) {
      _showSnack('No previous purchase found.');
    }
  }

  Future<void> _buy(BuildContext sheetContext) async {
    Navigator.pop(sheetContext);

    setState(() => _isPurchasing = true);

    final started = await PurchaseService.instance.purchaseRemoveAds();

    if (mounted) {
      setState(() => _isPurchasing = false);
    }

    if (!started && mounted) {
      _showSnack('Could not start purchase. Try again.');
    }
  }

  void _showPurchaseSheet() {
    final String price = PurchaseService.instance.priceString;
    final bool hasPrice = price != '...';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      barrierColor: JX.scrim,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        final double bottomInset = MediaQuery.of(ctx).padding.bottom;
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 24 + bottomInset),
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
                const SizedBox(height: 24),

                // Icon
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: JX.warnBg,
                  ),
                  child: const Icon(
                    Icons.diamond_outlined,
                    size: 34,
                    color: JX.green,
                  ),
                ),
                const SizedBox(height: 16),

                Text(
                  'Remove ads',
                  textAlign: TextAlign.center,
                  style: jx(24, FontWeight.w800, JX.ink, ls: -0.7, height: 1.2),
                ),
                const SizedBox(height: 10),
                Text(
                  'Enjoy Jambixo without ads popping up while you study.',
                  textAlign: TextAlign.center,
                  style: jx(13.5, FontWeight.w400, JX.muted,
                      ls: -0.1, height: 1.35),
                ),
                const SizedBox(height: 19),

                _benefitRow('No ads while using the app'),
                const SizedBox(height: 14),
                _benefitRow('Study without distractions'),
                const SizedBox(height: 14),
                _benefitRow('Pay once and keep it forever'),

                const SizedBox(height: 20),

                // Price box
                Container(
                  width: double.infinity,
                  height: 70,
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  decoration: BoxDecoration(
                    color: JX.mint,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: JX.green, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'One-time payment',
                              style: jx(12.5, FontWeight.w500, JX.muted,
                                  ls: -0.1),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Yours forever',
                              style: jx(13.5, FontWeight.w700, JX.green,
                                  ls: -0.1),
                            ),
                          ],
                        ),
                      ),
                      if (hasPrice)
                        Text(
                          price,
                          style: jx(32, FontWeight.w800, JX.green, ls: -0.8),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                JXButton(
                  label: hasPrice ? 'Buy now · $price' : 'Continue',
                  height: 58,
                  radius: 16,
                  fontSize: 16,
                  onPressed: () => _buy(ctx),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      flex: 171,
                      child: JXOutlineButton(
                        label: 'Restore purchase',
                        height: 52,
                        radius: 16,
                        fontSize: 14.5,
                        onPressed: () => _restore(ctx),
                      ),
                    ),
                    Expanded(
                      flex: 159,
                      child: SizedBox(
                        height: 52,
                        child: TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          style: TextButton.styleFrom(
                            foregroundColor: JX.muted,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: Text(
                            'Maybe later',
                            style: jx(14.5, FontWeight.w600, JX.muted,
                                ls: -0.2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _benefitRow(String text) {
    return Row(
      children: [
        const SizedBox(width: 4),
        Container(
          width: 26,
          height: 26,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: JX.mintTile,
          ),
          child: const Icon(Icons.check_rounded, size: 16, color: JX.green),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: jx(14.5, FontWeight.w600, JX.ink, ls: -0.2),
          ),
        ),
      ],
    );
  }
}
