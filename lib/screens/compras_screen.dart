import 'package:flutter/material.dart';
import '../manager/app_data.dart';
import '../screens/pago_screen.dart';

class CarritoScreen extends StatefulWidget {
  const CarritoScreen({super.key});

  @override
  State<CarritoScreen> createState() => _CarritoScreenState();
}

class _CarritoScreenState extends State<CarritoScreen> {
  Map<int, int> cantidades = {};
  Map<int, bool> seleccionados = {};

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < AppData.carrito.length; i++) {
      cantidades[i] = 1;
      seleccionados[i] = true;
    }
  }

  double calcularTotal() {
    double total = 0;
    for (int i = 0; i < AppData.carrito.length; i++) {
      if (seleccionados[i] == true) {
        total += AppData.carrito[i]['precio'] * cantidades[i]!;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final carrito = AppData.carrito;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          "Cesta (${carrito.length})",
          style: const TextStyle(
            fontSize: 26,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      backgroundColor: const Color.fromARGB(255, 223, 167, 167),

      body: Column(
        children: [
          // ====================== LISTA ======================
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 140),
              itemCount: carrito.length,
              itemBuilder: (context, index) {
                final p = carrito[index];

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: seleccionados[index],
                        activeColor: Colors.red,
                        onChanged: (v) {
                          setState(() => seleccionados[index] = v!);
                        },
                      ),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          p['imagen'],
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    p['nombre'],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      AppData.carrito.removeAt(index);
                                      cantidades.remove(index);
                                      seleccionados.remove(index);
                                    });
                                  },
                                  child: const Icon(
                                    Icons.delete,
                                    size: 26,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "MX\$${p['precio']}",
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    if (cantidades[index]! > 1) {
                                      setState(
                                        () => cantidades[index] =
                                            cantidades[index]! - 1,
                                      );
                                    }
                                  },
                                  child: const Icon(
                                    Icons.remove_circle_outline,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 8),

                                Text(
                                  cantidades[index].toString(),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(width: 8),

                                InkWell(
                                  onTap: () {
                                    setState(
                                      () => cantidades[index] =
                                          cantidades[index]! + 1,
                                    );
                                  },
                                  child: const Icon(
                                    Icons.add_circle_outline,
                                    size: 28,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // ================= TOTAL + BOTÓN PAGAR =================
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: const BoxDecoration(
              color: Colors.transparent,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Row(
              children: [
                Checkbox(
                  value: !seleccionados.containsValue(false),
                  activeColor: Colors.red,
                  onChanged: (v) {
                    for (int i = 0; i < seleccionados.length; i++) {
                      seleccionados[i] = v!;
                    }
                    setState(() {});
                  },
                ),

                const Text(
                  "Todos",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const Spacer(),

                Text(
                  "MX\$${calcularTotal().toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),

                const SizedBox(width: 15),

                // ************ BOTÓN PAGAR ************
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MetodoPagoScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Pagar",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
