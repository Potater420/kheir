import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';

/// A bottom sheet with a list of options and a check next to the selected
/// one. Returns null if dismissed. The result is wrapped in a record so that
/// choosing an option whose value is itself null can be told apart.
Future<({T value})?> showChoiceSheet<T>({
  required BuildContext context,
  required String title,
  required List<({T value, String label})> options,
  required T selected,
}) {
  return showModalBottomSheet<({T value})>(
    context: context,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.l),
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            for (final option in options)
              ListTile(
                title: Text(option.label),
                trailing: option.value == selected
                    ? Icon(Icons.check, color: theme.colorScheme.primary)
                    : null,
                onTap: () =>
                    Navigator.of(sheetContext).pop((value: option.value)),
              ),
          ],
        ),
      );
    },
  );
}