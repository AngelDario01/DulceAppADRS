import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Iniciar sesión
  Future<User?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      // Errores esperados de Firebase
      print("Error de FirebaseAuth: ${e.code} - ${e.message}");
      return null;
    } catch (e) {
      // Otros errores inesperados
      print("Error inesperado en login: $e");
      return null;
    }
  }

  // Registrar usuario
  Future<User?> register(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      print("Error de FirebaseAuth en registro: ${e.code} - ${e.message}");
      return null;
    } catch (e) {
      print("Error inesperado en registro: $e");
      return null;
    }
  }

  // Cerrar sesión
  Future<void> logout() async {
    await _auth.signOut();
  }
}
