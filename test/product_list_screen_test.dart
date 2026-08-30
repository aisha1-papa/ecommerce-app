import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/providers/product_provider.dart';
import 'package:ecommerce_app/screens/product_list_screen.dart';

void main() {
final testProducts = [
const Product(
id: 1,
name: 'Ordinateur portable',
description: 'Un ordinateur pour travailler',
category: 'Électronique',
price: 800.0,
imageUrl: 'https://example.com/computer.jpg',
),
const Product(
id: 2,
name: 'Casque audio',
description: 'Un casque confortable',
category: 'Audio',
price: 100.0,
imageUrl: 'https://example.com/headphones.jpg',
),
];

Widget createTestWidget() {
return ProviderScope(
overrides: [
productsProvider.overrideWith(
(ref) async => testProducts,
),
],
child: const MaterialApp(
home: ProductListScreen(),
),
);
}

testWidgets('affiche les produits après le chargement', (
WidgetTester tester,
) async {
await tester.pumpWidget(createTestWidget());


await tester.pumpAndSettle();

expect(
  find.text('Ordinateur portable'),
  findsOneWidget,
);

expect(
  find.text('Casque audio'),
  findsOneWidget,
);


});

testWidgets('affiche le champ de recherche', (
WidgetTester tester,
) async {
await tester.pumpWidget(createTestWidget());


await tester.pumpAndSettle();

expect(
  find.byType(TextField),
  findsOneWidget,
);

expect(
  find.text('Rechercher un produit...'),
  findsOneWidget,
);


});

testWidgets('la recherche filtre les produits', (
WidgetTester tester,
) async {
await tester.pumpWidget(createTestWidget());


await tester.pumpAndSettle();

final searchField = find.byType(TextField);

await tester.enterText(
  searchField,
  'Casque',
);

await tester.pump();

expect(
  find.text('Casque audio'),
  findsOneWidget,
);

expect(
  find.text('Ordinateur portable'),
  findsNothing,
);


});

testWidgets('affiche les options de tri', (
WidgetTester tester,
) async {
await tester.pumpWidget(createTestWidget());


await tester.pumpAndSettle();

expect(
  find.text('Trier par :'),
  findsOneWidget,
);

expect(
  find.text('Prix croissant'),
  findsOneWidget,
);


});
}
