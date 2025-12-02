import 'package:flutter/material.dart';
import '../manager/app_data.dart';

class PastelesNavidenosScreen extends StatefulWidget {
  const PastelesNavidenosScreen({super.key});

  @override
  State<PastelesNavidenosScreen> createState() =>
      _PastelesNavidenosScreenState();
}

class _PastelesNavidenosScreenState extends State<PastelesNavidenosScreen> {
  final List<Map<String, dynamic>> _gridProductos = [
    {
      'imagen': 'assets/pastelnav1.jpg',
      'nombre': 'Pastel decorado de rojo con un pino navideño',
      'precio': 180.0,
    },
    {
      'imagen': 'assets/pastelnav2.jpg',
      'nombre': 'Pastel decorado de verde, blanco y rojo con un pino navideño',
      'precio': 200.0,
    },
    {
      'imagen': 'assets/pastelnav3.jpg',
      'nombre':
          'Pastel decorado de verde con rojo y pino con regalos navideños',
      'precio': 160.0,
    },
    {
      'imagen': 'assets/pastelnav4.jpg',
      'nombre': 'Pastel decorado con blanco y rojo y arreglos navideños',
      'precio': 220.0,
    },
    {
      'imagen': 'assets/pastelnav5.jpg',
      'nombre': 'Pastel decorado como regalos y como reno',
      'precio': 170.0,
    },
    {
      'imagen': 'assets/pastelnav6.jpg',
      'nombre': 'Pastel decorado solo con pinos navideños',
      'precio': 180.0,
    },
    {
      'imagen': 'assets/pastelnav7.jpg',
      'nombre': 'Pastel decorado de blanco con un pino navideño',
      'precio': 200.0,
    },
    {
      'imagen': 'assets/pastelnav8.jpg',
      'nombre': 'Pastel decorado de blanco con un pino navideño y un reno',
      'precio': 160.0,
    },
  ];

  // --------------------- FAVORITOS ---------------------
  bool esFavorito(Map<String, dynamic> p) {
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
  // -----------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 97, 204, 223),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          'Pasteles navideños',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GridView.builder(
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
                      icon: const Icon(Icons.shopping_cart, color: Colors.red),
                      onPressed: () {
                        AppData.carrito.add(producto);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Agregado al carrito")),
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
    );
  }
}
