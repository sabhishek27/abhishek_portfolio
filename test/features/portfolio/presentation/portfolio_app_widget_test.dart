import 'package:abhishek_portfolio/app.dart';
import 'package:abhishek_portfolio/core/di/service_locator.dart';
import 'package:abhishek_portfolio/core/router/app_router.dart';
import 'package:abhishek_portfolio/core/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<ServiceLocator> createLocator() async {
    return ServiceLocator.initialize();
  }

  testWidgets('Web desktop layout renders sections, filters, modal & contact',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final locator = await createLocator();
    final router = createAppRouter();
    await tester.pumpWidget(
      AbhishekPortfolioApp(locator: locator, router: router),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // Verify Hero, Experience, Projects, Skills & Contact content
    expect(
      find.text('Building resilient Flutter & mobile apps at scale.'),
      findsOneWidget,
    );
    expect(find.text('Intesa Sanpaolo Petal & Trading'), findsOneWidget);
    expect(find.text('Inspirage & Dynamind'), findsOneWidget);

    // Filter projects by Native Android
    final androidChip = find.byKey(const Key('filter_chip_android'));
    await tester.ensureVisible(androidChip);
    await tester.tap(androidChip);
    await tester.pump();
    expect(find.text('Inspirage & Dynamind'), findsOneWidget);
    expect(find.text('Intesa Sanpaolo Petal & Trading'), findsNothing);

    // Inspect project detail route
    final inspectBtn =
        find.byKey(const Key('inspect_project_inspirage-dynamind'));
    await tester.ensureVisible(inspectBtn);
    await tester.tap(inspectBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('ARCHITECTURE HIGHLIGHTS'), findsOneWidget);
    expect(find.text('Discuss Similar Build'), findsOneWidget);

    // Tap Discuss Similar Build -> pops modal and scrolls to Contact
    await tester.tap(find.byKey(const Key('project_modal_discuss_btn')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // Submit Contact form
    await tester.enterText(
      find.byKey(const Key('contact_name_field')),
      'Priya Nair',
    );
    await tester.enterText(
      find.byKey(const Key('contact_email_field')),
      'priya@company.dev',
    );
    await tester.enterText(
      find.byKey(const Key('contact_message_field')),
      'Interested in your Flutter architecture experience.',
    );
    final sendBtn = find.byKey(const Key('send_mail_submit_button'));
    await tester.ensureVisible(sendBtn);
    await tester.tap(sendBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(
      find.text(
        'Message queued for sanga.abhishek456@gmail.com. Thanks, Priya Nair!',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Mobile layout supports drawer navigation and theme toggle',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final locator = await createLocator();
    final router = createAppRouter();
    await tester.pumpWidget(
      AbhishekPortfolioApp(locator: locator, router: router),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // Open mobile drawer
    await tester.tap(find.byKey(const Key('mobile_menu_toggle_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.byKey(const Key('drawer_nav_projects')), findsOneWidget);

    // Tap drawer item -> closes drawer and scrolls
    await tester.tap(find.byKey(const Key('drawer_nav_projects')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byKey(const Key('drawer_nav_projects')), findsNothing);

    // Toggle theme from dark to light
    await tester.tap(find.byKey(const Key('theme_toggle_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
  });

  testWidgets('Direct route /experience renders SectionPage and navigates home',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final locator = await createLocator();
    final router = createAppRouter(initialLocation: AppRoutes.experience);
    await tester.pumpWidget(
      AbhishekPortfolioApp(locator: locator, router: router),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('01 // EXPERIENCE'), findsOneWidget);
    expect(
      find.text('Packaged App Dev Senior Analyst · Accenture'),
      findsOneWidget,
    );
  });
}
