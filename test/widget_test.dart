import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task3/features/activity/presentation/widgets/activity_form.dart';
import 'package:task3/generated/l10n/app_localizations.dart';
import 'package:task3/models/fitness_entry.dart';
import 'package:task3/widgets/app_drawer.dart';
import 'package:task3/widgets/empty_state_widget.dart';
import 'package:task3/widgets/navigation/app_page_scaffold.dart';
import 'package:task3/widgets/progress_card.dart';
import 'package:task3/widgets/section_header.dart';
import 'package:task3/widgets/stat_card.dart';
import 'package:task3/widgets/status_badge.dart';

/// Mirrors the app's MaterialApp localization setup so widgets that read
/// `AppLocalizations` can be pumped. Screens that build an AuthService or
/// ActivityRepository need a live Firebase app and are exercised on device.
Widget _host(Widget child) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('AppPageScaffold resolves Scaffold.of for the drawer toggle', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        AppPageScaffold(
          section: AppSection.home,
          title: 'Home',
          onSectionChanged: () {},
          body: const Text('body'),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('ActivityForm populates fields from an existing entry', (
    tester,
  ) async {
    final key = GlobalKey<ActivityFormState>();

    await tester.pumpWidget(
      _host(
        SingleChildScrollView(
          child: ActivityForm(
            key: key,
            initial: FitnessEntry(
              id: 'id',
              exerciseType: 'Running',
              duration: 30,
              calories: 250,
              steps: 3000,
              date: DateTime(2026, 1, 1),
            ),
            isSaving: false,
            onSubmit: () {},
            onCancel: () {},
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('30'), findsOneWidget);
    expect(find.text('250'), findsOneWidget);
    expect(find.text('3000'), findsOneWidget);
    expect(key.currentState!.validate(), isTrue);
  });

  testWidgets('ActivityForm rejects empty numeric fields', (tester) async {
    final key = GlobalKey<ActivityFormState>();

    await tester.pumpWidget(
      _host(
        SingleChildScrollView(
          child: ActivityForm(
            key: key,
            isSaving: false,
            onSubmit: () {},
            onCancel: () {},
          ),
        ),
      ),
    );

    expect(key.currentState!.validate(), isFalse);
  });

  testWidgets('ActivityForm reports submission and cancellation', (
    tester,
  ) async {
    var submitted = false;
    var cancelled = false;

    await tester.pumpWidget(
      _host(
        SingleChildScrollView(
          child: ActivityForm(
            isSaving: false,
            onSubmit: () => submitted = true,
            onCancel: () => cancelled = true,
          ),
        ),
      ),
    );

    final cancel = find.widgetWithText(OutlinedButton, 'Cancel');
    await tester.ensureVisible(cancel);
    await tester.pumpAndSettle();
    await tester.tap(cancel);

    expect(cancelled, isTrue);
    expect(submitted, isFalse);
  });

  testWidgets('StatCard scales long values without overflowing', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        const Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.directions_walk_rounded,
                title: 'Steps',
                value: '1234567',
                subtitle: 'Goal 10000 steps',
              ),
            ),
          ],
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('1234567'), findsOneWidget);
  });

  testWidgets('ProgressCard shows a bounded percentage badge', (tester) async {
    await tester.pumpWidget(
      _host(
        const ProgressCard(
          icon: Icons.timer_outlined,
          title: 'Steps',
          current: 25000,
          goal: 10000,
          unit: 'steps',
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('100%'), findsOneWidget);
  });

  testWidgets('StatusBadge renders each tone', (tester) async {
    for (final tone in StatusTone.values) {
      await tester.pumpWidget(
        _host(StatusBadge(label: 'Status ${tone.name}', tone: tone)),
      );
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('SectionHeader supports a trailing widget', (tester) async {
    await tester.pumpWidget(
      _host(
        SectionHeader(
          title: 'Daily',
          subtitle: 'Sub',
          trailing: TextButton(onPressed: () {}, child: const Text('See all')),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('EmptyStateWidget shows its action', (tester) async {
    var pressed = false;
    await tester.pumpWidget(
      _host(
        EmptyStateWidget(
          icon: Icons.history_rounded,
          title: 'No activities',
          description: 'Add your first activity.',
          actionLabel: 'Add',
          onAction: () => pressed = true,
        ),
      ),
    );

    expect(find.text('No activities'), findsOneWidget);
    await tester.tap(find.text('Add'));
    expect(pressed, isTrue);
  });
}
