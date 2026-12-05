import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/main.dart';

void main() {
  testWidgets('add, view, edit, important, delete', (tester) async {
    await tester.pumpWidget(const NotesApp());

    expect(find.text('Нет заметок'), findsOneWidget);

    // add
    await tester.enterText(find.byType(TextField), 'Первая заметка');
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text('Первая заметка'), findsOneWidget);

    // view (tap) - wait for double-tap timeout
    await tester.tap(find.text('Первая заметка'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('Заметка'), findsOneWidget);
    await tester.tap(find.text('Закрыть'));
    await tester.pumpAndSettle();

    // important (double tap)
    await tester.tap(find.text('Первая заметка'));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.text('Первая заметка'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.star), findsOneWidget);

    // edit (long press)
    await tester.longPress(find.text('Первая заметка'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Измененная заметка');
    await tester.tap(find.widgetWithText(TextButton, 'Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text('Измененная заметка'), findsOneWidget);

    // swipe right -> unmark important
    await tester.drag(find.byType(Dismissible), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.star), findsNothing);

    // swipe left -> delete
    await tester.drag(find.byType(Dismissible), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.text('Измененная заметка'), findsNothing);
    expect(find.text('Нет заметок'), findsOneWidget);
  });
}
