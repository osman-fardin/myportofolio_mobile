import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/screens/experience_detail_screen.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/project_card.dart';

import 'support/experience_fixture.dart';
import 'support/test_app.dart';

void main() {
  testWidgets(
    'Experience list displays pending loading without a second request',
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
        testHarness(const ExperienceListScreen(), api: api, loggedIn: false),
      );
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 30));
      expect(count, 1);
      pending.complete(http.Response('[]', 200));
      await tester.pumpAndSettle();
      expect(find.text('Belum ada pengalaman.'), findsOneWidget);
    },
  );

  testWidgets(
    'Public Experience list reads once, refreshes, and opens all detail fields',
    (tester) async {
      var count = 0;
      final api = ApiClient(
        client: MockClient((r) async {
          expect(r.headers['Authorization'], isNull);
          count++;
          return http.Response(jsonEncode([experienceJson]), 200);
        }),
      );
      addTearDown(api.close);
      await tester.pumpWidget(
        testHarness(const ExperienceListScreen(), api: api, loggedIn: false),
      );
      await tester.pumpAndSettle();
      expect(count, 1);
      await tester.pump();
      expect(count, 1);
      await tester.tap(find.byTooltip('Refresh pengalaman'));
      await tester.pumpAndSettle();
      expect(count, 2);
      await tester.tap(find.text('Asisten Praktikum'));
      await tester.pumpAndSettle();
      expect(find.byType(ExperienceDetailScreen), findsOneWidget);
      for (final value in [
        'ID',
        'Kategori',
        'Kode kategori',
        'Deskripsi',
        'Poin deskripsi',
        'URL thumbnail',
        'Waktu mulai',
        'Waktu selesai',
        'Status',
        'Jumlah star',
        'Star pada respons ini',
      ]) {
        expect(find.text(value), findsOneWidget);
      }
      expect(find.byType(Image), findsNothing);
      expect(find.text('f5daa4ea-38bd-4c98-8bb3-aa54fd3f69ea'), findsOneWidget);
    },
  );

  testWidgets(
    'Experience error retries to empty and pull refresh returns data',
    (tester) async {
      var count = 0;
      final api = ApiClient(
        client: MockClient((_) async {
          count++;
          return count == 1
              ? http.Response('private trace', 500)
              : http.Response(
                  jsonEncode(count == 2 ? [] : [experienceJson]),
                  200,
                );
        }),
      );
      addTearDown(api.close);
      await tester.pumpWidget(
        testHarness(const ExperienceListScreen(), api: api),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('private trace'), findsNothing);
      await tester.tap(find.text('Coba lagi'));
      await tester.pumpAndSettle();
      expect(find.text('Belum ada pengalaman.'), findsOneWidget);
      await tester.drag(find.byType(ListView), const Offset(0, 350));
      await tester.pumpAndSettle();
      expect(find.text('Asisten Praktikum'), findsOneWidget);
      expect(count, 3);
    },
  );

  testWidgets(
    'Home Experience card and drawer expose public browsing to guests',
    (tester) async {
      await tester.pumpWidget(testApp(loggedIn: false));
      final card = find.widgetWithText(ItemCard, 'Lihat Pengalaman');
      await tester.ensureVisible(card);
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(find.byType(ExperienceListScreen), findsOneWidget);
      expect(find.byType(LoginScreen), findsNothing);
      await tester.tap(find.byType(DrawerButton));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(ListTile, 'Lihat Pengalaman'), findsOneWidget);
      expect(find.byType(LeftDrawer), findsOneWidget);
    },
  );

  testWidgets(
    'Guest add from Experience list requires login; cancel keeps list',
    (tester) async {
      await tester.pumpWidget(
        testHarness(const ExperienceListScreen(), loggedIn: false),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(ExperienceListScreen), findsOneWidget);
    },
  );

  testWidgets(
    'Nullable Experience detail remains usable at 320px and 200% text',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(
        MaterialApp(
          home: ExperienceDetailScreen(
            experience: Experience.fromJson({
              ...experienceJson,
              'thumbnail': 'javascript:alert(1)',
            }),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(Image), findsNothing);
      await tester.ensureVisible(find.text('Star pada respons ini'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
}
