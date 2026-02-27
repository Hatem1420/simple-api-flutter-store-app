import 'package:flutter/material.dart';
import 'package:flutter_store_app/core/navigation/navigation_router.dart';
import 'package:flutter_store_app/presentation/state_management/cart_provider.dart';
import 'package:flutter_store_app/presentation/state_management/product_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: NavigationRouter.router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: .dark, colorSchemeSeed: Colors.blueAccent),
    );
  }
}
