import 'package:flutter/material.dart';
import '../manager/app_data.dart';

class PastelBautizoScreen extends StatefulWidget {
  const PastelBautizoScreen({super.key});

  @override
  State<PastelBautizoScreen> createState() => _PastelBautizoScreenState();
}

class _PastelBautizoScreenState extends State<PastelBautizoScreen> {
  final List<Map<String, dynamic>> _gridProductos = [
    {
      'imagen': 'assets/pastelcon1.jpg',
      'nombre': 'Pastel decorado solo con una cruz',
      'precio': 180.0,
    },
    {
      'imagen': 'assets/pastelcon2.jpg',
      'nombre': 'Pastel rectangular decorado de color blanco',
      'precio': 200.0,
    },
    {
      'imagen': 'assets/pastelcon3.jpg',
      'nombre': 'Pastel de comunión decorado con un ramo de uvas',
      'precio': 160.0,
    },
    {
      'imagen': 'assets/pastelcon4.jpg',
      'nombre': 'Pastel de confirmación decorado con el uvas y copa',
      'precio': 220.0,
    },
    {
      'imagen': 'assets/pastelcon5.jpg',
      'nombre': 'Pastel de bautizo decorado con uvas verdes y moradas',
      'precio': 170.0,
    },
    {
      'imagen': 'assets/pastelcon6.jpg',
      'nombre': 'Pastel de confirmación de mujer decorado con flores blancas',
      'precio': 180.0,
    },
    {
      'imagen': 'assets/pastelcon7.jpg',
      'nombre': 'Pastel de comunión decorado con una cruz y una paloma',
      'precio': 200.0,
    },
    {
      'imagen': 'assets/pastelcon8.jpg',
      'nombre': 'Pastel de bautizo, confirmación y comunión',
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
          'Pasteles de bautizos, confirmaciones y comuniones',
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
