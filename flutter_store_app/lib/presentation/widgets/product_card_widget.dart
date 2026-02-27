import 'package:flutter/material.dart';
import 'package:flutter_store_app/core/navigation/route_name.dart';
import 'package:flutter_store_app/model/product_model.dart';
import 'package:flutter_store_app/presentation/state_management/cart_provider.dart';
import 'package:flutter_store_app/presentation/state_management/product_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ProductCardWidget extends StatelessWidget {
  const ProductCardWidget({
    super.key,
    required this.product,
    required this.productProvider,
  });
  final ProductModel product;
  final ProductProvider productProvider;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () async => await context
            .push('${RouteName.allProductToInfoScreen}${product.id}')
            .then((_) => productProvider.singleProductInfo = null),
        child: Column(
          spacing: 5,
          mainAxisAlignment: .spaceBetween,
          children: [
            SizedBox(
              height: 100,
              child: Image.network(
                product.image,
                loadingBuilder: (context, child, loadingProgress) =>
                    loadingProgress == null
                    ? child
                    : LinearProgressIndicator(color: Colors.grey),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
              child: Text(product.title, maxLines: 2),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Align(
                    alignment: .topCenter,
                    child: Text('${product.price} USD'),
                  ),
                  IconButton(
                    color: Colors.blueAccent,
                    onPressed: () {
                      context.read<CartProvider>().addToCart(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Product is added to the cart'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    icon: Icon(Icons.add_box_sharp),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
