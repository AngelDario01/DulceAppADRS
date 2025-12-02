/*import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dulceappadrs/models/gif.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase
import 'login_screen.dart'; // Para redirigir al login si se cierra sesión

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<List<Gif>> _listadoGifs;

  Future<List<Gif>> _getGifts() async {
    final response = await http.get(
      Uri.parse(
        'https://api.giphy.com/v1/gifs/trending?api_key=bJlsQKpwxvXSYCl8mrxcrjdH7Hgy4ThJ&limit=10&offset=0&rating=g&bundle=messaging_non_clips',
      ),
    );

    List<Gif> gifs = [];
    if (response.statusCode == 200) {
      String body = utf8.decode(response.bodyBytes);
      final jsonData = jsonDecode(body);
      for (var item in jsonData["data"]) {
        gifs.add(Gif(item["title"], item["images"]["original"]["url"]));
      }
      return gifs;
    } else {
      throw Exception('Error en la conexión');
    }
  }

  @override
  void initState() {
    super.initState();
    _listadoGifs = _getGifts();
  }

  Future<void> _confirmSignOut() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );

    if (result == true) {
      await FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      appBar: AppBar(
        title: const Text(
          'Perfil',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black),
            onPressed: _confirmSignOut,
          ),
        ],
      ),
      body: FutureBuilder(
        future: _listadoGifs,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return GridView.count(
              crossAxisCount: 2,
              children: _listGifs(snapshot.data),
            );
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return const Center(child: Text("Ocurrió un error"));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  List<Widget> _listGifs(data) {
    List<Widget> gifs = [];
    for (var gif in data) {
      gifs.add(
        Card(
          child: Column(
            children: [
              Expanded(child: Image.network(gif.url, fit: BoxFit.fill)),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(gif.name),
              ),
            ],
          ),
        ),
      );
    }
    return gifs;
  }
}*/
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  final _formKey = GlobalKey<FormState>();

  final _nombreController = TextEditingController();
  final _apellidoController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _emailController = TextEditingController();

  final _focusNombre = FocusNode();
  final _focusApellido = FocusNode();
  final _focusTelefono = FocusNode();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool _editNombre = false;
  bool _editApellido = false;
  bool _editTelefono = false;
  bool _showSaveButton = false;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _telefonoController.dispose();
    _emailController.dispose();
    _focusNombre.dispose();
    _focusApellido.dispose();
    _focusTelefono.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    final user = _auth.currentUser;
    if (user != null) {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        _nombreController.text = data['nombre'] ?? '';
        _apellidoController.text = data['apellido'] ?? '';
        _telefonoController.text = data['telefono'] ?? '';
        _emailController.text = data['email'] ?? '';
      }
    }
  }

  void _enableEdit(String field) {
    setState(() {
      if (field == "nombre") {
        _editNombre = true;
        FocusScope.of(context).requestFocus(_focusNombre);
      }
      if (field == "apellido") {
        _editApellido = true;
        FocusScope.of(context).requestFocus(_focusApellido);
      }
      if (field == "telefono") {
        _editTelefono = true;
        FocusScope.of(context).requestFocus(_focusTelefono);
      }
      _showSaveButton = true;
    });
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    final user = _auth.currentUser;
    if (user != null) {
      try {
        await _firestore.collection('users').doc(user.uid).update({
          'nombre': _nombreController.text.trim(),
          'apellido': _apellidoController.text.trim(),
          'telefono': _telefonoController.text.trim(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Perfil actualizado correctamente'),
            backgroundColor: Colors.green,
          ),
        );

        setState(() {
          _editNombre = false;
          _editApellido = false;
          _editTelefono = false;
          _showSaveButton = false;
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Error al actualizar perfil: $e'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        setState(() => loading = false);
      }
    }
  }

  Future<void> _selectImage() async {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Tomar foto'),
                onTap: () async {
                  Navigator.pop(context);
                  final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
                  if (pickedFile != null) {
                    setState(() => _image = File(pickedFile.path));
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Seleccionar de galería'),
                onTap: () async {
                  Navigator.pop(context);
                  final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                  if (pickedFile != null) {
                    setState(() => _image = File(pickedFile.path));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmSignOut() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Cerrar sesión')),
        ],
      ),
    );

    if (result == true) {
      await _auth.signOut();
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
      }
    }
  }

  Widget _buildEditableTextFormField({
    required String label,
    required TextEditingController controller,
    required bool enabled,
    required FocusNode focusNode,
    required VoidCallback onEdit,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: !enabled,
      focusNode: focusNode,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.black),
        filled: true,
        fillColor: Colors.white.withOpacity(0.2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        suffixIcon: !enabled
            ? IconButton(
          icon: const Icon(Icons.edit, color: Colors.black),
          onPressed: onEdit,
        )
            : null,
      ),
      onTap: () {
        if (!enabled) onEdit();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 97, 204, 223),
      appBar: AppBar(
        title: const Text(
          'Perfil',
          style: TextStyle(
            color: Color.fromARGB(198, 189, 29, 141),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Color.fromARGB(198, 189, 29, 141)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // FOTO DE PERFIL
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  _image != null
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.file(_image!, width: 150, height: 150, fit: BoxFit.cover),
                  )
                      : const CircleAvatar(
                    radius: 75,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, size: 80, color: Colors.white),
                  ),
                  if (_image == null)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: _selectImage,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.deepPurple,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: const Icon(Icons.camera_alt, color: Colors.white, size: 28),
                        ),
                      ),
                    ),
                ],
              ),

              // BOTÓN EDITAR FOTO SI YA HAY FOTO
              if (_image != null)
                TextButton.icon(
                  onPressed: _selectImage,
                  icon: const Icon(Icons.camera_alt, color: Colors.white),
                  label: const Text(
                    'Editar foto de perfil',
                    style: TextStyle(color: Colors.white),
                  ),
                ),

              const SizedBox(height: 20),

              // CAMPOS EDITABLES
              _buildEditableTextFormField(
                label: "Nombre",
                controller: _nombreController,
                enabled: _editNombre,
                focusNode: _focusNombre,
                validator: (value) => value == null || value.isEmpty ? "Campo obligatorio" : null,
                onEdit: () => _enableEdit("nombre"),
              ),
              const SizedBox(height: 15),
              _buildEditableTextFormField(
                label: "Apellido",
                controller: _apellidoController,
                enabled: _editApellido,
                focusNode: _focusApellido,
                validator: (value) => value == null || value.isEmpty ? "Campo obligatorio" : null,
                onEdit: () => _enableEdit("apellido"),
              ),
              const SizedBox(height: 15),
              _buildEditableTextFormField(
                label: "Teléfono",
                controller: _telefonoController,
                keyboardType: TextInputType.phone,
                enabled: _editTelefono,
                focusNode: _focusTelefono,
                validator: (value) {
                  if (value == null || value.isEmpty) return "Campo obligatorio";
                  if (value.length < 10) return "Mínimo 10 dígitos";
                  return null;
                },
                onEdit: () => _enableEdit("telefono"),
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _emailController,
                readOnly: true,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  labelText: "Correo",
                  labelStyle: const TextStyle(color: Colors.black),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.2),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // BOTONES GUARDAR Y CANCELAR
              if (_showSaveButton)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: loading ? null : _saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: loading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text('Guardar cambios', style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _loadUserData();
                          setState(() {
                            _editNombre = false;
                            _editApellido = false;
                            _editTelefono = false;
                            _showSaveButton = false;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Cancelar cambios', style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 15),

              // BOTÓN CERRAR SESIÓN
              ElevatedButton(
                onPressed: _confirmSignOut,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Cerrar sesión', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


