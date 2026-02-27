import 'package:flutter/material.dart';
import 'package:flutter_store_app/presentation/state_management/cart_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class NavBarWidget extends StatelessWidget {
  const NavBarWidget({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blueAccent,
        currentIndex: navigationShell.currentIndex,
        onTap: (value) => navigationShell.goBranch(value),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.shop), label: 'Products'),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: .none,
              children: [
                Icon(Icons.shopping_cart),
                Positioned(
                  left: -10,
                  top: -5,
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: BoxDecoration(
                      shape: .circle,
                      color: Colors.blueAccent,
                    ),
                    child: Center(
                      child: Text(
                        context.watch<CartProvider>().cartCount.toString(),
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            label: 'Cart',
          ),
        ],
      ),
      body: navigationShell,
    );
  }
}
