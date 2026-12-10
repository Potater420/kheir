import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../widgets/primary_button.dart';
import 'update_service.dart';

/// Wraps the whole app. If this version is older than the one allowed in
/// Remote Config, it covers everything with the update screen.
class UpdateGate extends StatefulWidget {
  const UpdateGate({required this.service, required this.child, super.key});

  final UpdateService service;
  final Widget child;

  @override
  State<UpdateGate> createState() => _UpdateGateState();
}

class _UpdateGateState extends State<UpdateGate> {
  UpdateInfo? _info;

  @override
  void initState() {
    super.initState();
    unawaited(_check());
  }

  Future<void> _check() async {
    final info = await widget.service.check();
    if (mounted) setState(() => _info = info);
  }

  @override
  Widget build(BuildContext context) {
    final info = _info;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        if (info != null && info.updateRequired)
          Positioned.fill(child: _ForceUpdateScreen(info: info)),
      ],
    );
  }
}

class _ForceUpdateScreen extends StatelessWidget {
  const _ForceUpdateScreen({required this.info});

  final UpdateInfo info;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.m,
            children: [
              Center(
                child: Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    color: AppColors.donateSubtle,
                    borderRadius: BorderRadius.circular(AppRadius.medallion),
                  ),
                  child: const Icon(
                    Icons.system_update_alt,
                    size: 52,
                    color: AppColors.onDonateSubtle,
                  ),
                ),
              ),
              Text(
                l10n.updateTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              Text(
                l10n.updateMessage,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.m),
              PrimaryButton(
                label: l10n.updateButton,
                onPressed: () => unawaited(
                  launchUrl(
                    Uri.parse(info.storeUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
              ),
              Text(
                l10n.updateVersion(info.currentVersion, info.minimumVersion),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}