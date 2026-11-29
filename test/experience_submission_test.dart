import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/project_card.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';

import 'support/experience_fixture.dart';
import 'support/test_app.dart';

Future<void> fillExperience(WidgetTester tester) async {
  for (final field in {
    'title': 'Draft pengalaman',
    'description': 'Mengajar praktikum.',
  }.entries) {
    final input = find.byKey(ValueKey('experience-${field.key}'));
    await tester.ensureVisible(input);
    await tester.enterText(input, field.value);
  }
}

Future<void> submitExperience(WidgetTester tester) async {
  final save = find.widgetWithText(ElevatedButton, 'Simpan');
  await tester.ensureVisible(save);
  await tester.tap(save);
  await tester.pump();
}

void main() {
  testWidgets('Guest Experience card and direct route cannot expose form', (
    tester,
  ) async {
    await tester.pumpWidget(testApp(loggedIn: false));
    final card = find.widgetWithText(ItemCard, 'Tambah Pengalaman');
    await tester.ensureVisible(card);
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      testHarness(const ExperienceFormPage(), loggedIn: false),
    );
    await tester.pumpAndSettle();
    expect(find.byType(Form), findsNothing);
    expect(
      find.text('Login untuk membuka formulir pengalaman.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'Guest drawer Experience entry requires login before navigation',
    (tester) async {
      await tester.pumpWidget(testApp(loggedIn: false));
      await tester.tap(find.byType(DrawerButton));
      await tester.pumpAndSettle();
      final entry = find.widgetWithText(ListTile, 'Tambah Pengalaman');
      await tester.scrollUntilVisible(
        entry,
        180,
        scrollable: find.descendant(
          of: find.byType(LeftDrawer),
          matching: find.byType(Scrollable),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(entry);
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(ExperienceFormPage), findsNothing);
    },
  );

  testWidgets(
    'Valid Experience POST confirms server values and returns refreshed list',
    (tester) async {
      var posts = 0;
      var gets = 0;
      final api = ApiClient(
        client: MockClient((r) async {
          if (r.method == 'POST') {
            posts++;
            expect(r.headers['Authorization'], 'Token fixture-token');
            return http.Response(
              jsonEncode({...experienceJson, 'title': 'Pengalaman tersimpan'}),
              201,
            );
          }
          gets++;
          return http.Response(
            jsonEncode(
              posts == 0
                  ? []
                  : [
                      {...experienceJson, 'title': 'Pengalaman tersimpan'},
                    ],
            ),
            200,
          );
        }),
      );
      addTearDown(api.close);
      await tester.pumpWidget(
        testHarness(const ExperienceListScreen(), api: api),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      await fillExperience(tester);
      await submitExperience(tester);
      await tester.pumpAndSettle();
      expect(find.text('Pengalaman berhasil disimpan'), findsOneWidget);
      expect(find.text('Pengalaman tersimpan'), findsOneWidget);
      await tester.tap(find.text('Lihat daftar'));
      await tester.pumpAndSettle();
      expect(find.byType(ExperienceFormPage), findsNothing);
      expect(find.text('Pengalaman tersimpan'), findsOneWidget);
      expect(posts, 1);
      expect(gets, 2);
    },
  );

  testWidgets(
    'Pending Experience POST disables inputs and prevents double submission',
    (tester) async {
      final pending = Completer<http.Response>();
      var count = 0;
      final api = ApiClient(
        client: MockClient((_) {
          count++;
          return pending.future;
        }),
      );
      addTearDown(api.close);
      await tester.pumpWidget(
        testHarness(const ExperienceFormPage(), api: api),
      );
      await fillExperience(tester);
      final queuedTap = tester
          .widget<ElevatedButton>(find.byType(ElevatedButton))
          .onPressed!;
      await submitExperience(tester);
      expect(
        tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed,
        isNull,
      );
      // A callback queued before disabling must not start another request.
      queuedTap();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(count, 1);
      pending.complete(http.Response(jsonEncode(experienceJson), 201));
      await tester.pumpAndSettle();
      expect(find.text('Pengalaman berhasil disimpan'), findsOneWidget);
    },
  );

  for (final status in [400, 403, 500, 200]) {
    testWidgets(
      'Experience HTTP $status retains draft/session and never confirms creation',
      (tester) async {
        final api = ApiClient(
          client: MockClient(
            (_) async => http.Response('<html>private trace</html>', status),
          ),
        );
        addTearDown(api.close);
        await tester.pumpWidget(
          testHarness(const ExperienceFormPage(), api: api),
        );
        await fillExperience(tester);
        await submitExperience(tester);
        await tester.pumpAndSettle();
        expect(find.text('Pengalaman berhasil disimpan'), findsNothing);
        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.textContaining('private trace'), findsNothing);
        final context = tester.element(find.byType(ExperienceFormPage));
        expect(context.read<AuthState>().isLoggedIn, isTrue);
        await tester.ensureVisible(
          find.byKey(const ValueKey('experience-title')),
        );
        expect(find.text('Draft pengalaman'), findsOneWidget);
      },
    );
  }

  testWidgets(
    'Revoked Experience token clears session and relogin retains draft without automatic POST',
    (tester) async {
      var count = 0;
      final api = ApiClient(
        client: MockClient((r) async {
          if (r.url.path.endsWith('/auth/token/')) {
            return http.Response('{"token":"new-fixture-token"}', 200);
          }
          count++;
          return count == 1
              ? http.Response('{}', 401)
              : http.Response(jsonEncode(experienceJson), 201);
        }),
      );
      addTearDown(api.close);
      await tester.pumpWidget(
        testHarness(const ExperienceFormPage(), api: api),
      );
      await fillExperience(tester);
      await submitExperience(tester);
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      final auth = tester.element(find.byType(LoginScreen)).read<AuthState>();
      expect(auth.isLoggedIn, isFalse);
      await tester.enterText(find.byType(TextFormField).at(0), 'fixture-user');
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'fixture-password',
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      expect(auth.token, 'new-fixture-token');
      expect(count, 1);
      await tester.ensureVisible(
        find.byKey(const ValueKey('experience-title')),
      );
      expect(find.text('Draft pengalaman'), findsOneWidget);
      await submitExperience(tester);
      await tester.pumpAndSettle();
      expect(count, 2);
      expect(find.text('Pengalaman berhasil disimpan'), findsOneWidget);
    },
  );

  testWidgets('Empty Experience input never reaches the API', (tester) async {
    var count = 0;
    final api = ApiClient(
      client: MockClient((_) async {
        count++;
        return http.Response('{}', 201);
      }),
    );
    addTearDown(api.close);
    await tester.pumpWidget(testHarness(const ExperienceFormPage(), api: api));
    await submitExperience(tester);
    await tester.pumpAndSettle();
    expect(count, 0);
    expect(find.text('Judul pengalaman tidak boleh kosong.'), findsOneWidget);
  });
}
