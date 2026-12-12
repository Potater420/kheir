import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/storage/preferences_storage.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/primary_button.dart';

enum _Next { guest, login, register }

/// Three intro slides, shown once on first launch.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({required this.preferences, super.key});

  final PreferencesStorage preferences;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _slideCount = 3;

  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isLast => _page == _slideCount - 1;

  Future<void> _finish(_Next next) async {
    await widget.preferences.setOnboardingSeen();
    if (!mounted) return;
    final router = GoRouter.of(context)..go(AppRoutes.home);
    if (next != _Next.guest) {
      final location =
          next == _Next.login ? AppRoutes.login : AppRoutes.register;
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => unawaited(router.push<void>(location)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final slides = [
      _Slide(
        icon: Icons.volunteer_activism_outlined,
        captionIcon: Icons.verified_outlined,
        caption: l10n.onboardingCaption1,
        title: l10n.onboardingTitle1,
        body: l10n.onboardingBody1,
      ),
      _Slide(
        icon: Icons.lock_outline,
        captionIcon: Icons.shield_outlined,
        caption: l10n.onboardingCaption2,
        title: l10n.onboardingTitle2,
        body: l10n.onboardingBody2,
      ),
      _Slide(
        icon: Icons.spa_outlined,
        captionIcon: Icons.spa_outlined,
        caption: l10n.onboardingCaption3,
        title: l10n.onboardingTitle3,
        body: l10n.onboardingBody3,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.m,
                AppSpacing.m,
                0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.onboardingWelcome,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  // The last slide has its own way out.
                  if (!_isLast)
                    TextButton(
                      onPressed: () => unawaited(_finish(_Next.guest)),
                      child: Text(l10n.onboardingSkip),
                    ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (index) => setState(() => _page = index),
                children: slides,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: AppSpacing.s,
              children: [
                for (var index = 0; index < _slideCount; index++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: index == _page ? 28 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == _page ? scheme.primary : scheme.outline,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: _isLast
                  ? Column(
                      spacing: AppSpacing.s,
                      children: [
                        PrimaryButton(
                          label: l10n.registerButton,
                          onPressed: () => unawaited(_finish(_Next.register)),
                        ),
                        SecondaryButton(
                          label: l10n.loginButton,
                          onPressed: () => unawaited(_finish(_Next.login)),
                        ),
                        GhostButton(
                          label: l10n.guestBrowse,
                          onPressed: () => unawaited(_finish(_Next.guest)),
                        ),
                      ],
                    )
                  : PrimaryButton(
                      label: l10n.onboardingNext,
                      onPressed: () => unawaited(
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({
    required this.icon,
    required this.captionIcon,
    required this.caption,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final IconData captionIcon;
  final String caption;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.l,
        children: [
          const SizedBox(height: AppSpacing.l),
          Container(
            padding: const EdgeInsets.all(AppSpacing.l),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
            child: Column(
              spacing: AppSpacing.m,
              children: [
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    borderRadius: BorderRadius.circular(AppRadius.l),
                  ),
                  child: Center(
                    child: Icon(icon, size: 96, color: scheme.primary),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(caption, style: theme.textTheme.labelMedium),
                    ),
                    Icon(captionIcon, size: 22, color: scheme.primary),
                  ],
                ),
              ],
            ),
          ),
          Text(title, style: theme.textTheme.headlineMedium),
          Text(
            body,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.l),
        ],
      ),
    );
  }
}