import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/diagnostics/diagnostics_service.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/push/push_service.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/primary_button.dart';

/// Developer tools: the push token and system information, all copyable.
/// It is shown in debug builds, and in release builds after the version in
/// Settings is tapped 7 times. Remove or lock it before a public release.
class DiagnosticsScreen extends StatefulWidget {
  const DiagnosticsScreen({
    required this.service,
    required this.push,
    super.key,
  });

  final DiagnosticsService service;
  final PushService push;

  @override
  State<DiagnosticsScreen> createState() => _DiagnosticsScreenState();
}

class _DiagnosticsScreenState extends State<DiagnosticsScreen> {
  late Future<DiagnosticsReport> _report = widget.service.collect();
  StreamSubscription<void>? _subscription;
  DiagnosticsReport? _last;
  String? _serverCheck;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // The token can change while this screen is open.
    _subscription = widget.push.changes.listen((_) => _reload());
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  void _reload() {
    if (!mounted) return;
    setState(() => _report = widget.service.collect());
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _copy(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) _toast('$label copied');
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsDiagnostics),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            tooltip: 'Reload',
            onPressed: _reload,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        child: PrimaryButton(
          label: 'Copy everything',
          onPressed: () {
            final report = _last;
            if (report != null) {
              unawaited(
                _copy(report.toText(serverCheck: _serverCheck), 'Diagnostics'),
              );
            }
          },
        ),
      ),
      body: SafeArea(
        child: FutureBuilder<DiagnosticsReport>(
          future: _report,
          builder: (context, snapshot) {
            final report = snapshot.data ?? _last;
            if (report == null) {
              return const Center(child: CircularProgressIndicator());
            }
            _last = report;

            return ListView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                // The push token, with its actions.
                _Card(
                  title: 'Push token',
                  children: [
                    SelectableText(
                      report.pushToken ?? 'No token yet. Press Reload.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                      ),
                    ),
                    Row(
                      spacing: AppSpacing.s,
                      children: [
                        Expanded(
                          child: SecondaryButton(
                            label: 'Copy',
                            onPressed: report.pushToken == null
                                ? null
                                : () => unawaited(
                                      _copy(report.pushToken!, 'Token'),
                                    ),
                          ),
                        ),
                        Expanded(
                          child: SecondaryButton(
                            label: 'New token',
                            onPressed: _busy
                                ? null
                                : () => unawaited(
                                      _run(() async {
                                        await widget.push.recreateToken();
                                        _reload();
                                      }),
                                    ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                for (final section in report.sections) ...[
                  const SizedBox(height: AppSpacing.l),
                  _Card(
                    title: section.title,
                    children: [
                      for (final row in section.rows)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(row.label, style: theme.textTheme.labelSmall),
                            SelectableText(
                              row.value,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      if (section.title == 'Session')
                        SecondaryButton(
                          label: 'Refresh session now',
                          onPressed: _busy
                              ? null
                              : () => unawaited(
                                    _run(() async {
                                      final result = await widget.service
                                          .refreshSession();
                                      _toast('Refresh result: $result');
                                      _reload();
                                    }),
                                  ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: AppSpacing.l),
                _Card(
                  title: 'Server',
                  children: [
                    Text(
                      _serverCheck ?? 'Not checked yet',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    SecondaryButton(
                      label: 'Check server',
                      onPressed: _busy
                          ? null
                          : () => unawaited(
                                _run(() async {
                                  final result =
                                      await widget.service.checkServer();
                                  if (mounted) {
                                    setState(() => _serverCheck = result);
                                  }
                                }),
                              ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.l),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.l),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.m,
        children: [Text(title, style: theme.textTheme.titleMedium), ...children],
      ),
    );
  }
}