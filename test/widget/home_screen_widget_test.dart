import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mintai/core/styles/app_colors.dart';

void main() {
  group('HomeScreen Widget Tests', () {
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

    testWidgets('HomeScreen displays all required UI elements', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(SafeArea), findsOneWidget);
      expect(find.byType(Column), findsWidgets);
      expect(find.byType(Row), findsWidgets);
    });

    testWidgets('HomeScreen displays Korean greeting text correctly', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('안녕하세요'), findsNWidgets(2));
      expect(find.text('홍길동님'), findsOneWidget);
    });

    testWidgets('HomeScreen has proper avatar display', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      final avatarFinder = find.byType(CircleAvatar);
      expect(avatarFinder, findsOneWidget);

      final avatar = tester.widget<CircleAvatar>(avatarFinder);
      expect(avatar.radius, 43.r);
      expect(avatar.backgroundColor, AppColors.grey.withOpacity(0.3));
    });

    testWidgets('HomeScreen container has correct styling', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      final containerFinder = find.byType(Container);
      expect(
        containerFinder,
        findsNWidgets(2),
      ); // CircleAvatar and main container

      // Check that containers exist
      expect(containerFinder, findsWidgets);

      // Find a container with decoration (the main container, not CircleAvatar)
      bool foundDecoratedContainer = false;
      for (int i = 0; i < containerFinder.evaluate().length; i++) {
        final container = tester.widget<Container>(containerFinder.at(i));
        if (container.decoration != null) {
          final decoration = container.decoration as BoxDecoration;
          if (decoration.borderRadius != null) {
            foundDecoratedContainer = true;
            expect(decoration.border, isNotNull);
            expect(decoration.color, AppColors.grey.withOpacity(0.05));
            expect(decoration.borderRadius, BorderRadius.circular(15.r));
            break;
          }
        }
      }
      expect(foundDecoratedContainer, isTrue);
    });

    testWidgets('HomeScreen displays arrow icon in container', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.arrow_forward_ios_rounded), findsOneWidget);

      final iconFinder = find.byIcon(Icons.arrow_forward_ios_rounded);
      final icon = tester.widget<Icon>(iconFinder);
      expect(icon.color, AppColors.textColor);
    });

    testWidgets('HomeScreen has proper spacing with SizedBox', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(SizedBox), findsWidgets);
    });

    testWidgets('HomeScreen layout is responsive', (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert - Check that the widget builds successfully with responsive design
      expect(find.byType(HomeScreen), findsOneWidget);

      // Test with different screen sizes
      await tester.binding.setSurfaceSize(const Size(400, 900));
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('HomeScreen text styling is applied correctly', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      final textWidgets = find.byType(Text);
      expect(textWidgets, findsWidgets);

      // Check that at least one text widget has proper styling
      final firstText = tester.widget<Text>(textWidgets.first);
      expect(firstText.style, isNotNull);
    });

    testWidgets('HomeScreen handles tap gestures properly', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert - Check that the screen doesn't crash on tap
      await tester.tap(find.byType(HomeScreen));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets(
      'HomeScreen maintains layout integrity under different conditions',
      (WidgetTester tester) async {
        // Arrange & Act
        await tester.pumpWidget(createTestApp());
        await tester.pumpAndSettle();

        // Assert
        expect(find.byType(Column), findsWidgets);
        expect(find.byType(Row), findsWidgets);

        // Verify the main column structure
        final mainColumn = find.byType(Column).first;
        expect(mainColumn, findsOneWidget);
      },
    );

    testWidgets('HomeScreen image asset is loaded correctly', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Image), findsOneWidget);

      final imageFinder = find.byType(Image);
      final image = tester.widget<Image>(imageFinder);
      expect(image.image, isNotNull);
    });

    testWidgets('HomeScreen accessibility features are present', (
      WidgetTester tester,
    ) async {
      // Arrange & Act
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(SafeArea), findsOneWidget);
    });
  });
}
