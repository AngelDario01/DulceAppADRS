import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path_provider/path_provider.dart';
import 'package:csv/csv.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import '/src/handlers/usuarios.dart';
import '/src/handlers/db.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  List<Registro> _registros = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _cargarRegistros();
  }

  Future<void> _cargarRegistros() async {
    final registros = await DB.getRegistros();
    setState(() => _registros = registros);
  }

  Future<void> _eliminar(Registro r) async {
    try {
      await DB.delete(r);

      final query = await _firestore
          .collection('registros')
          .where('correo', isEqualTo: r.correo)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        await _firestore
            .collection('registros')
            .doc(query.docs.first.id)
            .delete();
      }

      await _cargarRegistros();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🗑️ Registro eliminado localmente y en Firestore'),
          backgroundColor: Colors.redAccent,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Error al eliminar: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _editar(Registro r) async {
    final nombreController = TextEditingController(text: r.nombre);
    final apellidosController = TextEditingController(text: r.apellidos);
    final fechaController = TextEditingController(text: r.fechaNacimiento);
    final telefonoController = TextEditingController(text: r.telefono);
    final correoController = TextEditingController(text: r.correo);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar registro'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
              ),
              TextField(
                controller: apellidosController,
                decoration: const InputDecoration(labelText: 'Apellidos'),
              ),
              TextField(
                controller: fechaController,
                decoration: const InputDecoration(
                  labelText: 'Fecha de nacimiento',
                ),
              ),
              TextField(
                controller: telefonoController,
                decoration: const InputDecoration(labelText: 'Teléfono'),
              ),
              TextField(
                controller: correoController,
                decoration: const InputDecoration(labelText: 'Correo'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              r.nombre = nombreController.text.trim();
              r.apellidos = apellidosController.text.trim();
              r.fechaNacimiento = fechaController.text.trim();
              r.telefono = telefonoController.text.trim();
              r.correo = correoController.text.trim();

              try {
                await DB.update(r);

                final query = await _firestore
                    .collection('registros')
                    .where('correo', isEqualTo: r.correo)
                    .limit(1)
                    .get();

                if (query.docs.isNotEmpty) {
                  await _firestore
                      .collection('registros')
                      .doc(query.docs.first.id)
                      .update({
                        'nombre': r.nombre,
                        'apellidos': r.apellidos,
                        'fechaNacimiento': r.fechaNacimiento,
                        'telefono': r.telefono,
                        'correo': r.correo,
                        'fechaActualizacion': FieldValue.serverTimestamp(),
                      });
                }

                await _cargarRegistros();
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      '✅ Registro actualizado localmente y en Firestore',
                    ),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('❌ Error al actualizar: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  Future<void> _respaldarDatos() async {
    try {
      if (_registros.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('⚠️ No hay datos para respaldar')),
        );
        return;
      }

      final List<List<dynamic>> filas = [
        ['Nombre', 'Apellidos', 'FechaNacimiento', 'Telefono', 'Correo'],
      ];
      for (var r in _registros) {
        filas.add([
          r.nombre,
          r.apellidos,
          r.fechaNacimiento,
          r.telefono,
          r.correo,
        ]);
      }

      final String csvData = const ListToCsvConverter().convert(filas);

      Directory baseDir;
      if (Platform.isAndroid) {
        baseDir = Directory('/storage/emulated/0/Download/dulceapp');
      } else {
        final docDir = await getApplicationDocumentsDirectory();
        baseDir = Directory('${docDir.path}/dulceapp');
      }

      if (!(await baseDir.exists())) {
        await baseDir.create(recursive: true);
      }

      final String fecha = DateFormat(
        'yyyy-MM-dd_HH-mm',
      ).format(DateTime.now());
      final String filePath = '${baseDir.path}/registro_$fecha.csv';
      final File file = File(filePath);
      await file.writeAsString(csvData);

      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Respaldo completado ✅'),
          content: Text(
            'El archivo CSV se creó correctamente en:\n\n$filePath',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.folder_open),
              label: const Text('Abrir archivo'),
              onPressed: () async {
                Navigator.pop(context);
                await OpenFilex.open(filePath);
              },
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('❌ Error al crear respaldo: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 97, 204, 223),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text(
          'Info Screen',
          style: TextStyle(
            color: Color.fromARGB(198, 189, 29, 141),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'respaldar') {
                _respaldarDatos();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'respaldar', child: Text('Respaldar datos')),
            ],
          ),
        ],
      ),
      body: _registros.isEmpty
          ? const Center(
              child: Text(
                'No hay registros guardados aún.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _registros.length,
              itemBuilder: (context, index) {
                final r = _registros[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 40.0, top: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildRichText('Nombre: ', r.nombre),
                              _buildRichText('Apellidos: ', r.apellidos),
                              _buildRichText(
                                'Fecha de nacimiento: ',
                                r.fechaNacimiento,
                              ),
                              _buildRichText('Teléfono: ', r.telefono),
                              _buildRichText('Correo: ', r.correo),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert),
                            onSelected: (value) {
                              if (value == 'Editar')
                                _editar(r);
                              else if (value == 'Eliminar')
                                _eliminar(r);
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'Editar',
                                child: Text('Editar'),
                              ),
                              PopupMenuItem(
                                value: 'Eliminar',
                                child: Text('Eliminar'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildRichText(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black, fontSize: 16),
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value ?? ''),
          ],
        ),
      ),
    );
  }
}
