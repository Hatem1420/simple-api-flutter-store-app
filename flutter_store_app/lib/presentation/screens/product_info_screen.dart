import 'package:flutter/material.dart';
import 'package:flutter_store_app/presentation/state_management/cart_provider.dart';
import 'package:flutter_store_app/presentation/state_management/product_provider.dart';
import 'package:provider/provider.dart';

class ProductInfoScreen extends StatefulWidget {
  const ProductInfoScreen({super.key, required this.id});
  final int id;

  @override
  State<ProductInfoScreen> createState() => _ProductInfoScreenState();
}

class _ProductInfoScreenState extends State<ProductInfoScreen> {
  @override
  void initState() {
    context.read<ProductProvider>().loadProduct(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final ProductProvider productProvider = context.watch<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Products Info'),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: productProvider.singleProductInfo == null
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Card(
                elevation: 0,
                child: Column(
                  crossAxisAlignment: .stretch,
                  spacing: 15,
                  children: [
                    Image.network(
                      productProvider.singleProductInfo!.image,
                      height: 300,
                    ),
                    Align(
                      alignment: .center,
                      child: Text(
                        productProvider.singleProductInfo!.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Text(
                      productProvider.singleProductInfo!.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'Price ${productProvider.singleProductInfo!.price} USD',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          '${productProvider.singleProductInfo!.rating.rate} out of 5 for ${productProvider.singleProductInfo!.rating.count} ratings',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    FilledButton(
                      onPressed: () {
                        context.read<CartProvider>().addToCart(
                          productProvider.singleProductInfo!,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Product is added to the cart'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Text('Add to Cart'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
