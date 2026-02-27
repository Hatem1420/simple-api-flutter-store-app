import 'package:flutter/material.dart';
import 'package:flutter_store_app/presentation/state_management/product_provider.dart';
import 'package:flutter_store_app/presentation/widgets/product_card_widget.dart';
import 'package:provider/provider.dart';

class AllProductScreen extends StatelessWidget {
  const AllProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductProvider productProvider = context.watch<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Products Menu'),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: productProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: productProvider.getAllProducts.length,
              itemBuilder: (context, index) {
                return ProductCardWidget(
                  product: productProvider.getAllProducts[index],
                  productProvider: productProvider,
                );
              },
            ),
    );
  }
}
