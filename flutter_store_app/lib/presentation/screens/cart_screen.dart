import 'package:flutter/material.dart';
import 'package:flutter_store_app/presentation/state_management/cart_provider.dart';
import 'package:flutter_store_app/presentation/widgets/cart_list_widget.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CartProvider cartProvider = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('My Cart'),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: cartProvider.getCartList.isEmpty
          ? Center(child: Text('No items in the cart'))
          : Column(
              children: [
                Expanded(
                  flex: 3,
                  child: ListView.builder(
                    itemCount: cartProvider.cartCount,
                    shrinkWrap: false,
                    primary: true,
                    itemBuilder: (context, index) {
                      return CartListWidget(
                        cartProvider: cartProvider,
                        cart: cartProvider.getCartList[index],
                        index: index,
                      );
                    },
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text('Total Items: ${cartProvider.getTotalItems()}'),
                        Text(
                          'Total Price: ${cartProvider.getTotalPrice().toStringAsFixed(2)}',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
