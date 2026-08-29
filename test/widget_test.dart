import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ecommerce_app/screens/product_list_screen.dart';

void main() {
testWidgets(
'E-commerce app se lance correctement',
(WidgetTester tester) async {
await tester.pumpWidget(
const ProviderScope(
child: MaterialApp(
home: ProductListScreen(),
),
),
);


  await tester.pumpAndSettle();

  expect(find.text('Boutique'), findsOneWidget);
},


);
}
