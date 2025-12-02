import 'package:flutter/material.dart';

class DetalleRecetaScreen extends StatelessWidget {
  final Map receta;

  const DetalleRecetaScreen({super.key, required this.receta});

  // Obtiene los ingredientes con su medida
  List<String> obtenerIngredientes() {
    List<String> ingredientes = [];

    for (int i = 1; i <= 20; i++) {
      final ing = receta["strIngredient$i"];
      final medida = receta["strMeasure$i"];

      if (ing != null && ing.toString().trim().isNotEmpty) {
        ingredientes.add("$ing - $medida");
      }
    }

    return ingredientes;
  }

  @override
  Widget build(BuildContext context) {
    final ingredientes = obtenerIngredientes();

    return Scaffold(
      appBar: AppBar(
        title: Text("Receta: ${receta["strMeal"]}"),
        backgroundColor: Colors.pink,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen grande
            Image.network(
              receta["strMealThumb"],
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título de la receta
                  Text(
                    receta["strMeal"],
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Categoría del pastel
                  Text(
                    "Categoría: ${receta["strCategory"] ?? 'No disponible'}",
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 20),

                  // Ingredientes en español
                  const Text(
                    "Ingredientes:",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  ...ingredientes.map(
                        (item) => Text(
                      "• $item",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Instrucciones en español
                  const Text(
                    "Preparación:",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    receta["strInstructions"] ?? "Sin instrucciones disponibles",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
