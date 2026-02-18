import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:example_state/main.dart';

void main() {
  testWidgets('Color mixer smoke test', (WidgetTester tester) async {
    
    await tester.pumpWidget(const ColorMixerApp());
    expect(find.text('Mezclador de Colores'), findsOneWidget);

    expect(find.text('RGB(0, 0, 0)'), findsOneWidget);

    final redSlider = find.byType(Slider).first;
    
    await tester.drag(redSlider, const Offset(100, 0));
    await tester.pump();

    expect(find.text('RGB(0, 0, 0)'), findsNothing);
  });
}
