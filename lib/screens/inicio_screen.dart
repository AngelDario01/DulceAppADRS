import 'dart:async';
import 'package:flutter/material.dart';
import '../manager/app_data.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  late PageController _pageController;
  final int _initialPage = 1000;
  Timer? _timer;

  final List<Map<String, dynamic>> _productos = [
    {
      'imagen': 'assets/pastel1.jpg',
      'nombre': 'Pastel de Chocolate',
      'precio': 180.0,
      'descuento': 150.0,
      'vendidos': 25,
      'calificacion': 4.8,
    },
    {
      'imagen': 'assets/pastel2.jpg',
      'nombre': 'Pastel de chocolate con Fresa',
      'precio': 200.0,
      'descuento': 175.0,
      'vendidos': 40,
      'calificacion': 4.9,
    },
    {
      'imagen': 'assets/pastel3.jpg',
      'nombre': 'Pastel de Vainilla',
      'precio': 160.0,
      'descuento': 140.0,
      'vendidos': 30,
      'calificacion': 4.7,
    },
    {
      'imagen': 'assets/pastel4.jpg',
      'nombre': 'Pastel Red Velvet',
      'precio': 220.0,
      'descuento': 200.0,
      'vendidos': 15,
      'calificacion': 4.9,
    },
    {
      'imagen': 'assets/pastel5.jpg',
      'nombre': 'Pastel de Zanahoria',
      'precio': 170.0,
      'descuento': 155.0,
      'vendidos': 20,
      'calificacion': 4.8,
    },
  ];

  final List<Map<String, dynamic>> _gridProductos = [
    {
      'imagen': 'assets/pastel6.jpg',
      'nombre': 'Pastel de tres leches',
      'precio': 180.0,
    },
    {
      'imagen': 'assets/pastel7.jpg',
      'nombre': 'Pastel de pan normal',
      'precio': 200.0,
    },
    {
      'imagen': 'assets/pastel8.jpg',
      'nombre': 'Pastel de pan normal de Vainilla',
      'precio': 160.0,
    },
    {
      'imagen': 'assets/pastel9.jpg',
      'nombre': 'Pastel Red Velvet con fondan',
      'precio': 220.0,
    },
    {
      'imagen': 'assets/pastel10.jpg',
      'nombre': 'Pastel de pan de Zanahoria',
      'precio': 170.0,
    },
    {
      'imagen': 'assets/pastel11.jpg',
      'nombre': 'Pastel de pan de Chocolate',
      'precio': 180.0,
    },
    {
      'imagen': 'assets/pastel13.jpg',
      'nombre': 'Pastel de pan de Fresa',
      'precio': 200.0,
    },
    {
      'imagen': 'assets/pastel14.jpg',
      'nombre': 'Pastel de pan de naranja',
      'precio': 160.0,
    },
  ];

  int get _numPages => _productos.length;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.5,
      initialPage: _initialPage,
    );

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  // --------------------- FAVORITOS FUNCIONES ---------------------

  bool esFavorito(Map<String, dynamic> p) {
    // Compara por nombre (o id si lo tuvieras)
    return AppData.favoritos.any((f) => f['nombre'] == p['nombre']);
  }

  void toggleFavorito(Map<String, dynamic> p) {
    setState(() {
      if (esFavorito(p)) {
        AppData.favoritos.removeWhere((f) => f['nombre'] == p['nombre']);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Eliminado de favoritos")));
      } else {
        AppData.favoritos.add(p);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Agregado a favoritos")));
      }
    });
  }

  // ---------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 200, 182, 228),
        title: const Text(
          'Inicio',
          style: TextStyle(
            color: Color.fromARGB(198, 189, 29, 141),
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              'OFERTAS DEL DIA',
              style: TextStyle(
                color: Color.fromARGB(197, 9, 61, 158),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 10),

            // -------------------------------- CARRUSEL --------------------------------
            SizedBox(
              height: 260,
              child: PageView.builder(
                controller: _pageController,
                itemBuilder: (context, index) {
                  final realIndex = index % _numPages;
                  final producto = _productos[realIndex];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                              ),
                              child: Image.asset(
                                producto['imagen'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  producto['nombre'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'MX\$${producto['precio']}',
                                      style: const TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                        color: Colors.grey,
                                        fontSize: 10,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'MX\$${producto['descuento']}',
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '${producto['vendidos']} vendidos ⭐${producto['calificacion']}',
                                  style: const TextStyle(fontSize: 10),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () => toggleFavorito(producto),
                                      child: Icon(
                                        esFavorito(producto)
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: Colors.red,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: () {
                                        AppData.carrito.add(producto);
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Agregado al carrito",
                                            ),
                                          ),
                                        );
                                      },
                                      child: const Icon(
                                        Icons.shopping_cart,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // -------------------------- GRID --------------------------
            const SizedBox(height: 10),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(10),
              itemCount: _gridProductos.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final producto = _gridProductos[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(14),
                            topRight: Radius.circular(14),
                          ),
                          child: Image.asset(
                            producto['imagen'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          producto['nombre'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          "MX\$${producto['precio']}",
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: Icon(
                              esFavorito(producto)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () => toggleFavorito(producto),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.shopping_cart,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              AppData.carrito.add(producto);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Agregado al carrito"),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
