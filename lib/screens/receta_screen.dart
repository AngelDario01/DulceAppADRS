import 'package:flutter/material.dart';
import '../service/recipe_service.dart';
import 'detalle_receta_screen.dart';

class RecetasScreen extends StatefulWidget {
  const RecetasScreen({super.key});

  @override
  State<RecetasScreen> createState() => _RecetasScreenState();
}

class _RecetasScreenState extends State<RecetasScreen> {
  final TextEditingController _searchController = TextEditingController();
  final RecipeService _service = RecipeService();

  List<dynamic> recetas = [];
  bool cargando = false;

  void buscar() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;

    setState(() => cargando = true);

    try {
      final data = await _service.buscarRecetas(query);
      setState(() {
        recetas = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error al buscar recetas")),
      );
    } finally {
      setState(() => cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Buscar Recetas de Pasteles"),
        backgroundColor: Colors.pink,
      ),
      body: Column(
        children: [
          // 🔥 BUSCADOR CON BOTÓN INTEGRADO
          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onSubmitted: (_) => buscar(),
                decoration: InputDecoration(
                  hintText: "Escribe el nombre del pastel...",
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 15),
                  prefixIcon: const Icon(Icons.cake, color: Colors.pink),

                  // 🔥 Botón dentro del mismo TextField
                  suffixIcon: Container(
                    margin: const EdgeInsets.only(right: 6),
                    child: ElevatedButton(
                      onPressed: buscar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        elevation: 0,
                      ),
                      child: const Icon(Icons.search, size: 22),
                    ),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide:
                    const BorderSide(color: Colors.pink, width: 2),
                  ),
                ),
              ),
            ),
          ),

          // 🔥 RESULTADOS
          Expanded(
            child: cargando
                ? const Center(child: CircularProgressIndicator())
                : recetas.isEmpty
                ? const Center(
                child: Text("Busca un pastel para ver recetas"))
                : ListView.builder(
              itemCount: recetas.length,
              itemBuilder: (context, index) {
                final receta = recetas[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: Image.network(
                      receta["strMealThumb"],
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                    title: Text(receta["strMeal"]),
                    subtitle: Text(
                        receta["strCategory"] ?? "Sin categoría"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetalleRecetaScreen(receta: receta),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
