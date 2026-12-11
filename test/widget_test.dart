import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:service_app/main.dart';
import 'package:service_app/views/home/home_view.dart';

void main() {
  testWidgets('home shows welcome, categories, and navigation', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeView()));

    expect(find.text('Hello, Welcome'), findsOneWidget);
    expect(find.text('What service do you need today?'), findsOneWidget);
    expect(find.text('Plumbing'), findsWidgets);
    expect(find.text('Electrical'), findsWidgets);
    expect(find.text('Home Maintenance'), findsWidgets);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('search finds service providers', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeView()));

    await tester.enterText(find.byType(TextField), 'Arjun');
    await tester.pump();

    expect(find.text('Search results'), findsOneWidget);
    expect(find.text('Arjun Sharma'), findsOneWidget);
    expect(find.text('No matches found'), findsNothing);
  });

  testWidgets('categories navigation displays every service category', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeView()));

    await tester.tap(find.byIcon(Icons.grid_view_outlined));
    await tester.pumpAndSettle();

    expect(find.text('All Categories'), findsOneWidget);
    for (final category in [
      'Plumbing',
      'Electrical',
      'Cleaning',
      'Painting',
      'Carpentry',
      'AC & Appliance Repair',
      'Pest Control',
      'Home Maintenance',
    ]) {
      expect(find.text(category), findsOneWidget);
    }
  });

  testWidgets('booking tab shows an empty state before a service is booked', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeView()));

    await tester.tap(find.byIcon(Icons.calendar_today_outlined));
    await tester.pumpAndSettle();

    expect(find.text('My Bookings'), findsOneWidget);
    expect(find.text('No bookings yet'), findsOneWidget);
  });

  testWidgets('customer can choose and book a category service', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeView()));

    await tester.tap(find.byIcon(Icons.grid_view_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Plumbing').first);
    await tester.pumpAndSettle();

    expect(find.text('Pipe Leakage Repair'), findsOneWidget);
    await tester.tap(find.text('Pipe Leakage Repair'));
    await tester.pumpAndSettle();

    expect(find.text('Search results'), findsOneWidget);
    expect(find.text('Pipe Leakage Repair'), findsWidgets);
    await tester.tap(find.text('Book'));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.calendar_today_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Pipe Leakage Repair'), findsOneWidget);
    expect(find.text('Requested'), findsOneWidget);
  });

  testWidgets('valid registration returns to the home screen', (tester) async {
    await tester.pumpWidget(const ServiceApp());

    expect(find.text('Create Your Account'), findsOneWidget);
    await tester.ensureVisible(find.text('Register'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Register'));
    await tester.pump();

    expect(find.text('Please enter your full name.'), findsOneWidget);
    expect(find.text('Create Your Account'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('fullNameField')),
      'Taylor Service',
    );
    await tester.enterText(
      find.byKey(const ValueKey('emailField')),
      'taylor@example.com',
    );
    await tester.enterText(
      find.byKey(const ValueKey('phoneField')),
      '1234567890',
    );
    await tester.ensureVisible(find.text('Register'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Welcome'), findsOneWidget);
    expect(
      find.text('Your account details are valid. Welcome aboard!'),
      findsOneWidget,
    );
  });

  testWidgets('home screen remains usable in landscape', (tester) async {
    tester.view.physicalSize = const Size(900, 420);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomeView()));

    expect(find.text('Hello, Welcome'), findsOneWidget);
    expect(find.text('Search for home services...'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
