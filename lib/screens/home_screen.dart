/*import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/src/handlers/usuarios.dart';
import '/src/handlers/db.dart';

class HomeScreen extends StatefulWidget {
  final Function(String) onAddItem;

  const HomeScreen({super.key, required this.onAddItem});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _apellidosController = TextEditingController();
  final TextEditingController _fechaController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> _agregarElemento() async {
    if (_formKey.currentState!.validate()) {
      // Crear modelo local
      final registro = Registro(
        nombre: _nombreController.text.trim(),
        apellidos: _apellidosController.text.trim(),
        fechaNacimiento: _fechaController.text.trim(),
        telefono: _telefonoController.text.trim(),
        correo: _correoController.text.trim(),
      );

      try {
        await DB.insert(registro);

        await _firestore.collection('registros').add({
          'nombre': registro.nombre,
          'apellidos': registro.apellidos,
          'fechaNacimiento': registro.fechaNacimiento,
          'telefono': registro.telefono,
          'correo': registro.correo,
          'fechaRegistro': FieldValue.serverTimestamp(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Registro guardado en local y en Firestore'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );

        final texto =
            'Nombre: ${registro.nombre}\nApellidos: ${registro.apellidos}\nFecha: ${registro.fechaNacimiento}\nTeléfono: ${registro.telefono}\nCorreo: ${registro.correo}';
        widget.onAddItem(texto);

        _nombreController.clear();
        _apellidosController.clear();
        _fechaController.clear();
        _telefonoController.clear();
        _correoController.clear();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Error al guardar en Firestore: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildTextFormField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 112, 87, 110),
              Color.fromARGB(255, 96, 128, 95),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(color: Colors.white),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const fondoColor = Color.fromARGB(255, 188, 216, 221);

    return Scaffold(
      backgroundColor: fondoColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text(
          'Categorias',
          style: TextStyle(
            color: Color.fromARGB(198, 189, 29, 141),
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextFormField(
                label: 'Nombre',
                controller: _nombreController,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 20),
              _buildTextFormField(
                label: 'Apellidos',
                controller: _apellidosController,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 20),
              _buildTextFormField(
                label: 'Fecha de nacimiento',
                controller: _fechaController,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 20),
              _buildTextFormField(
                label: 'Teléfono',
                controller: _telefonoController,
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Campo obligatorio';
                  if (v.length < 10) return 'Debe tener al menos 10 dígitos';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextFormField(
                label: 'Correo electrónico',
                controller: _correoController,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Campo obligatorio';
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) {
                    return 'Correo inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _agregarElemento,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Guardar Registro',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/
import 'package:dulceappadrs/screens/bautizos_screen.dart';
import 'package:dulceappadrs/screens/boda_screen.dart';
import 'package:dulceappadrs/screens/damas_screen.dart';
import 'package:dulceappadrs/screens/hombres_screen.dart';
import 'package:dulceappadrs/screens/navidad_screen.dart';
import 'package:dulceappadrs/screens/receta_screen.dart';

import 'package:dulceappadrs/screens/xv_screen.dart';
import 'package:flutter/material.dart';
import 'ninos_screen.dart';
// Importa tu pantalla

class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key});

  // Lista de categorías y rutas
  final List<Map<String, dynamic>> categories = const [
    {"nombre": "Pasteles para niños", "ruta": PastelesNinoScreen()},
    {
      "nombre": "pasteles para dama",
      "ruta": PastelDamaScreen(), // Agrega tu pantalla de vainilla
    },
    {
      "nombre": "Pasteles para caballero",
      "ruta": PastelesHombreScreen(), // Agrega tu pantalla de fresa
    },
    {
      "nombre": "Pasteles para xv años",
      "ruta": PastelesXVScreen(), // Agrega tu pantalla de nutella
    },
    {
      "nombre": "Pasteles para bodas",
      "ruta": PastelesBodaScreen(), // Agrega tu pantalla de nutella
    },
    {
      "nombre": "Pasteles para bautizos, confirmaciones y comuniones",
      "ruta": PastelBautizoScreen(), // Agrega tu pantalla de nutella
    },
    {
      "nombre": "Pasteles navideños",
      "ruta": PastelesNavidenosScreen(), // Agrega tu pantalla de nutella
    },
    {
      "nombre": "Buscador de recetas",
      "ruta": RecetasScreen(), // Agrega tu pantalla de nutella
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 119, 128, 128),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text(
          'Categorías',
          style: TextStyle(
            color: Color.fromARGB(198, 189, 29, 141),
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: ListTile(
                title: Text(
                  category["nombre"],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  if (category["ruta"] != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => category["ruta"]),
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
