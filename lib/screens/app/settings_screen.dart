import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    final langs = {
      'en': 'English',
      'fr': 'Français',
      'ar': 'العربية',
    };
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(t.text('theme'),
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<ThemeMode>(
          selected: {state.themeMode},
          onSelectionChanged: (s) => state.setTheme(s.first),
          segments: [
            ButtonSegment(
                value: ThemeMode.light, label: Text(t.text('light'))),
            ButtonSegment(value: ThemeMode.dark, label: Text(t.text('dark'))),
            ButtonSegment(
                value: ThemeMode.system, label: Text(t.text('system'))),
          ],
        ),
        const SizedBox(height: 28),
        Text(t.text('language'),
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        DropdownButtonFormField<Locale>(
          value: state.locale,
          items: AppLocalizations.supported
              .map((l) => DropdownMenuItem(
                  value: l, child: Text(langs[l.languageCode] ?? l.languageCode)))
              .toList(),
          onChanged: (l) => state.setLocale(l!),
          decoration: const InputDecoration(),
        ),
        const SizedBox(height: 28),
        FilledButton.tonal(
          onPressed: () => state.logout(),
          child: Text(t.text('logout')),
        ),
      ],
    );
  }
}
