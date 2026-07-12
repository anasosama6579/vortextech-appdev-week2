import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:vortextech_appdev_week2/core/di/app_dependencies.dart';
import 'package:vortextech_appdev_week2/core/routing/app_router.dart';
import 'package:vortextech_appdev_week2/core/routing/routes.dart';
import 'package:vortextech_appdev_week2/core/theming/app_theme.dart';
import 'package:vortextech_appdev_week2/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpTodoApp(WidgetTester tester) async {
    final dependencies = await AppDependencies.init();
    await tester.pumpWidget(MyApp(dependencies: dependencies));
    await tester.pumpAndSettle();
  }

  testWidgets('loads empty todo list', (WidgetTester tester) async {
    await pumpTodoApp(tester);

    expect(find.textContaining('No tasks yet'), findsOneWidget);
  });

  testWidgets('adds a task', (WidgetTester tester) async {
    await pumpTodoApp(tester);

    await tester.enterText(find.byType(TextField), 'Buy groceries');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries'), findsOneWidget);
    expect(find.textContaining('No tasks yet'), findsNothing);
  });

  testWidgets('completes a task with strikethrough', (WidgetTester tester) async {
    await pumpTodoApp(tester);

    await tester.enterText(find.byType(TextField), 'Walk the dog');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    final textWidget = tester.widget<Text>(find.text('Walk the dog'));
    expect(textWidget.style?.decoration, TextDecoration.lineThrough);
  });

  testWidgets('deletes a task via delete icon', (WidgetTester tester) async {
    await pumpTodoApp(tester);

    await tester.enterText(find.byType(TextField), 'Read a book');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    expect(find.text('Read a book'), findsNothing);
  });

  testWidgets('persists tasks locally', (WidgetTester tester) async {
    await pumpTodoApp(tester);

    await tester.enterText(find.byType(TextField), 'Persistent task');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    final dependencies = await AppDependencies.init();
    final router = AppRouter(dependencies);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        initialRoute: Routes.todo,
        onGenerateRoute: router.onGenerateRoute,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Persistent task'), findsOneWidget);
  });
}
