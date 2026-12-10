import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Wraps the whole app. When the phone has no connection, a slim banner
/// slides in at the top. The app's own screens stay exactly where they are.
class ConnectivityBanner extends StatefulWidget {
  const ConnectivityBanner({required this.child, super.key});

  final Widget child;

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  bool _offline = false;

  @override
  void initState() {
    super.initState();
    unawaited(_check());
    _subscription = Connectivity().onConnectivityChanged.listen(_update);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  Future<void> _check() async {
    _update(await Connectivity().checkConnectivity());
  }

  void _update(List<ConnectivityResult> results) {
    final offline =
        results.isEmpty || results.every((r) => r == ConnectivityResult.none);
    if (offline != _offline && mounted) setState(() => _offline = offline);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    // The child is always in the same place in the tree, so showing or
    // hiding the banner never resets the app's navigation.
    return Column(
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topCenter,
          child: _offline
              ? Material(
                  color: AppColors.donateSubtle,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.l,
                        vertical: AppSpacing.s,
                      ),
                      child: Row(
                        spacing: AppSpacing.s,
                        children: [
                          const Icon(
                            Icons.wifi_off,
                            size: 18,
                            color: AppColors.onDonateSubtle,
                          ),
                          Expanded(
                            child: Text(
                              l10n.offlineBanner,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.onDonateSubtle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
        Expanded(
          // While the banner shows, it already covers the status bar area.
          child: MediaQuery.removePadding(
            context: context,
            removeTop: _offline,
            child: widget.child,
          ),
        ),
      ],
    );
  }
}