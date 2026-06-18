import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/login_screen.dart';
import 'screens/products_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/favorites_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: MaterialApp(
        title: 'Mobile Arquitetura',
        theme: ThemeData(
          useMaterial3: true,
          primaryColor: const Color(0xFF1f1d4e),
          scaffoldBackgroundColor: const Color(0xFFabb9de),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1f1d4e),
            foregroundColor: Colors.white,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1f1d4e),
              foregroundColor: Colors.white,
            ),
          ),
          textTheme: const TextTheme(
            bodyMedium: TextStyle(color: Color(0xFF1f1d4e)),
            bodySmall: TextStyle(color: Color(0xFF1f1d4e)),
          ),
        ),
        home: Consumer<AuthProvider>(
          builder: (context, authProvider, _) {
            if (authProvider.isAuthenticated) {
              return ProductsScreen();
            } else {
              return LoginScreen();
            }
          },
        ),
      ),
    );
  }
}
