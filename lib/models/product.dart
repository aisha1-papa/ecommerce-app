class Product {
final int id;
final String name;
final String description;
final String category;
final double price;
final String imageUrl;

const Product({
required this.id,
required this.name,
required this.description,
required this.category,
required this.price,
required this.imageUrl,
});

Product copyWith({
int? id,
String? name,
String? description,
String? category,
double? price,
String? imageUrl,
}) {
return Product(
id: id ?? this.id,
name: name ?? this.name,
description: description ?? this.description,
category: category ?? this.category,
price: price ?? this.price,
imageUrl: imageUrl ?? this.imageUrl,
);
}
}
