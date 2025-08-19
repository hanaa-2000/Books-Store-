import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/services/provider_api.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProviderApi>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : productProvider.error != null
              ? Center(child: Text('Error: ${productProvider.error}'))
              : ListView.builder(
                  itemCount: productProvider.categories.length,
                  itemBuilder: (context, index) {
                    final category = productProvider.categories[index];
                    return ListTile(
                      title: Text(category),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductsScreen(category: category),
                          ),
                        );
                      },
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => productProvider.fetchCategories(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
class ProductsScreen extends StatefulWidget {
  final String category;

  const ProductsScreen({super.key, required this.category});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {


  @override
  void initState() {
    super.initState();
    // Fetch products when the screen is initialized
    Future.microtask(() {
      Provider.of<ProviderApi>(context, listen: false)
          .fetchProductsByCategory(widget.category);
    });
  }
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProviderApi>(context,listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
      ),
      body: FutureBuilder(
        future: productProvider.fetchProductsByCategory(widget.category),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            final products = productProvider.productsByCategory[""] ?? [];
            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ListTile(
                  title: Text(product.title!),
                  subtitle: Text('\$${product.price}'),
                  leading: Image.network(product.img!, width: 50, height: 50),
                );
              },
            );
          }
        },
      ),
    );
  }
}
