import 'package:dulceappadrs/screens/compras_screen.dart';
import 'package:flutter/material.dart';
import '/screens/inicio_screen.dart';
import '/screens/home_screen.dart';
import '/screens/favorito_screen.dart';
import '/screens/perfil_screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // 🔥 Tu lista original conservada exactamente igual
    final List<Widget> _screens = [
      const InicioScreen(),
      CategoryScreen(),
      const FavoritosScreen(),
      const CarritoScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      extendBody: true, // necesario para que el body se meta detrás del menú

      body: Stack(
        children: [
          // 🌈 FONDO 100% TRANSPARENTE
          Container(color: Colors.transparent),

          // 🔥 Pantallas SIEMPRE arriba del menú
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: _screens[_selectedIndex],
            ),
          ),
        ],
      ),

      // ------------------------------
      //      MENÚ INFERIOR (BLANCO)
      // ------------------------------
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        height: 60,

        backgroundColor: Colors.transparent, // detrás del menú
        color: Colors.red, // menú blanco (conservado)
        buttonBackgroundColor: const Color.fromARGB(
          0,
          255,
          255,
          255,
        ), // círculo blanco al seleccionar

        animationDuration: const Duration(milliseconds: 300),
        animationCurve: Curves.easeInOut,

        items: const [
          Icon(Icons.home, color: Colors.black, size: 32),
          Icon(Icons.category, color: Colors.black, size: 32),
          Icon(Icons.favorite, color: Colors.black, size: 32),
          Icon(Icons.shopping_cart, color: Colors.black, size: 32),
          Icon(Icons.person, color: Colors.black, size: 32),
        ],

        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
