import 'package:flutter/material.dart';
import 'package:flutter_store_app/core/navigation/route_name.dart';
import 'package:flutter_store_app/model/cart_model.dart';
import 'package:flutter_store_app/presentation/state_management/cart_provider.dart';
import 'package:flutter_store_app/presentation/state_management/product_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CartListWidget extends StatelessWidget {
  const CartListWidget({
    super.key,
    required this.cartProvider,
    required this.cart,
    required this.index,
  });
  final CartProvider cartProvider;
  final CartModel cart;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      onDismissed: (direction) => cartProvider.removeItem(index),
      background: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        color: Colors.redAccent,
        child: Align(alignment: .centerRight, child: Text('Remove')),
      ),
      key: Key(index.toString()),
      child: ListTile(
        onTap: () async => await context
            .push('${RouteName.allProductToInfoScreen}${cart.product.id}')
            .then((_) {
              if (context.mounted) {
                context.read<ProductProvider>().singleProductInfo = null;
              }
            }),
        leading: Image.network(cart.product.image, width: 60),
        title: Text(cart.product.title, maxLines: 2, overflow: .ellipsis),
        subtitle: Text('${cart.product.price} USD'),
        trailing: Row(
          mainAxisSize: .min,
          spacing: 7,
          children: [
            SizedBox(
              width: 25,
              height: 25,
              child: IconButton.filled(
                style: ButtonStyle(
                  backgroundColor: .all(Colors.blueAccent),
                  padding: .all(EdgeInsets.all(0)),
                  shape: .all(OvalBorder()),
                  iconSize: .all(20),
                  iconColor: .all(Colors.white),
                ),
                onPressed: () => cartProvider.incrementQuantity(index),
                icon: Icon(Icons.add),
              ),
            ),
            Text(
              cart.quantity.toString(),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            SizedBox(
              width: 25,
              height: 25,
              child: IconButton.filled(
                style: ButtonStyle(
                  backgroundColor: .all(Colors.blueAccent),
                  padding: .all(EdgeInsets.all(0)),
                  shape: .all(OvalBorder()),
                  iconSize: .all(20),
                  iconColor: .all(Colors.white),
                ),
                onPressed: () => cartProvider.decrementQuantity(index),
                icon: Icon(Icons.remove),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
