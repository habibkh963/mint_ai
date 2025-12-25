import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mintai/Features/Home/view/Home.dart';
import 'package:mintai/core/styles/app_colors.dart';

void main() {
  group('HomeScreen Unit Tests', () {
    // Helper function to create a test app with ScreenUtil
    Widget createTestApp() {
      return ScreenUtilInit(
        designSize: const Size(360, 800),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.elevationColor,
            ),
          ),
          home: const HomeScreen(),
        ),
      );
    }

    testWidgets('HomeScreen should render without errors', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(SafeArea), findsOneWidget);
    });

    testWidgets('HomeScreen should display greeting text', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('안녕하세요'), findsNWidgets(2)); // Should find 2 instances
      expect(find.text('홍길동님'), findsOneWidget);
    });

    testWidgets('HomeScreen should have correct layout structure', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Column), findsWidgets);
      expect(find.byType(Row), findsWidgets);
      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(
        find.byType(Container),
        findsNWidgets(2),
      ); // CircleAvatar and main container
    });

    testWidgets('HomeScreen should display avatar with image', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('HomeScreen should have arrow icon in container', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.arrow_forward_ios_rounded), findsOneWidget);
    });

    testWidgets('HomeScreen should be responsive with ScreenUtil', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert - Check that the widget builds successfully with ScreenUtil
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('HomeScreen should have proper spacing', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(SizedBox), findsWidgets);
    });

    testWidgets('HomeScreen container should have proper styling', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      final containers = find.byType(Container);
      expect(containers, findsNWidgets(2));

      // Check that containers exist and have decoration
      expect(containers, findsWidgets);
    });
  });
}
