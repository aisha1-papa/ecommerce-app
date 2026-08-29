
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/product_provider.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'favorites_screen.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends ConsumerStatefulWidget {
  const ProductListScreen({super.key});

  @override
  ConsumerState<ProductListScreen> createState() =>
      _ProductListScreenState();
}

class _ProductListScreenState
    extends ConsumerState<ProductListScreen> {
  String searchQuery = '';
  String selectedCategory = 'Toutes';
  String sortOption = 'Prix croissant';

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Boutique'),
        centerTitle: true,
        actions: [
          // Mes commandes
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const OrdersScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.receipt_long_outlined,
            ),
            tooltip: 'Mes commandes',
          ),

          // Mes favoris
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const FavoritesScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.favorite_border,
            ),
            tooltip: 'Mes favoris',
          ),

          // Panier
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const CartScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.shopping_cart_outlined,
            ),
            tooltip: 'Panier',
          ),
        ],
      ),

      body: productsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),

        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 60,
                  color: Colors.red,
                ),

                const SizedBox(height: 16),

                const Text(
                  'Une erreur est survenue.',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                FilledButton(
                  onPressed: () {
                    ref.invalidate(
                      productsProvider,
                    );
                  },
                  child: const Text(
                    'Réessayer',
                  ),
                ),
              ],
            ),
          ),
        ),

        data: (products) {
          final categories = [
            'Toutes',
            ...products
                .map(
                  (product) => product.category,
                )
                .toSet(),
          ];

          var filteredProducts =
              products.where((product) {
            final query =
                searchQuery.toLowerCase().trim();

            final matchesSearch =
                product.name
                        .toLowerCase()
                        .contains(query) ||
                    product.description
                        .toLowerCase()
                        .contains(query);

            final matchesCategory =
                selectedCategory == 'Toutes' ||
                    product.category ==
                        selectedCategory;

            return matchesSearch &&
                matchesCategory;
          }).toList();

          // Tri
          if (sortOption == 'Prix croissant') {
            filteredProducts.sort(
              (a, b) =>
                  a.price.compareTo(b.price),
            );
          } else if (sortOption ==
              'Prix décroissant') {
            filteredProducts.sort(
              (a, b) =>
                  b.price.compareTo(a.price),
            );
          } else if (sortOption == 'Nom') {
            filteredProducts.sort(
              (a, b) =>
                  a.name.compareTo(b.name),
            );
          }

          return Column(
            children: [
              // Recherche
              Padding(
                padding:
                    const EdgeInsets.all(16),
                child: TextField(
                  decoration: InputDecoration(
                    hintText:
                        'Rechercher un produit...',
                    prefixIcon: const Icon(
                      Icons.search,
                    ),
                    suffixIcon:
                        searchQuery.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  setState(() {
                                    searchQuery =
                                        '';
                                  });
                                },
                                icon: const Icon(
                                  Icons.clear,
                                ),
                              )
                            : null,
                    border:
                        const OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
              ),

              // Catégories
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection:
                      Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  itemCount:
                      categories.length,
                  itemBuilder:
                      (context, index) {
                    final category =
                        categories[index];

                    return Padding(
                      padding:
                          const EdgeInsets.only(
                        right: 8,
                      ),
                      child: ChoiceChip(
                        label: Text(
                          category,
                        ),
                        selected:
                            selectedCategory ==
                                category,
                        onSelected: (_) {
                          setState(() {
                            selectedCategory =
                                category;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),

              // Tri
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    const Text(
                      'Trier par :',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child:
                          DropdownButton<String>(
                        value: sortOption,
                        isExpanded: true,
                        items: const [
                          DropdownMenuItem(
                            value:
                                'Prix croissant',
                            child: Text(
                              'Prix croissant',
                            ),
                          ),
                          DropdownMenuItem(
                            value:
                                'Prix décroissant',
                            child: Text(
                              'Prix décroissant',
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'Nom',
                            child: Text(
                              'Nom',
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          if (value == null) {
                            return;
                          }

                          setState(() {
                            sortOption =
                                value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Produits
              Expanded(
                child:
                    filteredProducts.isEmpty
                        ? const Center(
                            child: Text(
                              'Aucun produit trouvé.',
                              style: TextStyle(
                                fontSize: 18,
                              ),
                            ),
                          )
                        : LayoutBuilder(
                            builder:
                                (
                              context,
                              constraints,
                            ) {
                              final crossAxisCount =
                                  constraints
                                              .maxWidth >=
                                          900
                                      ? 4
                                      : constraints
                                                  .maxWidth >=
                                              600
                                          ? 3
                                          : 2;

                              return GridView.builder(
                                padding:
                                    const EdgeInsets
                                        .all(16),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount:
                                      crossAxisCount,
                                  crossAxisSpacing:
                                      16,
                                  mainAxisSpacing:
                                      16,
                                  childAspectRatio:
                                      0.70,
                                ),
                                itemCount:
                                    filteredProducts
                                        .length,
                                itemBuilder:
                                    (
                                  context,
                                  index,
                                ) {
                                  final product =
                                      filteredProducts[
                                          index];

                                  return Card(
                                    clipBehavior:
                                        Clip.antiAlias,
                                    elevation: 3,
                                    child:
                                        InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (
                                              context,
                                            ) =>
                                                ProductDetailScreen(
                                              product:
                                                  product,
                                            ),
                                          ),
                                        );
                                      },
                                      child:
                                          Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                        children: [
                                          Expanded(
                                            child:
                                                Image.network(
                                              product
                                                  .imageUrl,
                                              width:
                                                  double.infinity,
                                              fit: BoxFit
                                                  .cover,
                                              errorBuilder:
                                                  (
                                                context,
                                                error,
                                                stackTrace,
                                              ) {
                                                return const Center(
                                                  child:
                                                      Icon(
                                                    Icons
                                                        .image_not_supported,
                                                    size:
                                                        50,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),

                                          Padding(
                                            padding:
                                                const EdgeInsets
                                                    .all(
                                              12,
                                            ),
                                            child:
                                                Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                              children: [
                                                Text(
                                                  product
                                                      .name,
                                                  maxLines:
                                                      1,
                                                  overflow:
                                                      TextOverflow
                                                          .ellipsis,
                                                  style:
                                                      const TextStyle(
                                                    fontWeight:
                                                        FontWeight
                                                            .bold,
                                                    fontSize:
                                                        16,
                                                  ),
                                                ),

                                                const SizedBox(
                                                  height:
                                                      6,
                                                ),

                                                Text(
                                                  product
                                                      .category,
                                                  style:
                                                      TextStyle(
                                                    color: Colors
                                                        .grey
                                                        .shade600,
                                                  ),
                                                ),

                                                const SizedBox(
                                                  height:
                                                      8,
                                                ),

                                                Text(
                                                  '${product.price.toStringAsFixed(2)} €',
                                                  style:
                                                      const TextStyle(
                                                    fontWeight:
                                                        FontWeight
                                                            .bold,
                                                    fontSize:
                                                        18,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }
}
