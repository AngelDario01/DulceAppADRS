class FavoritosManager {
  static List<Map<String, dynamic>> favoritos = [];

  static void agregarFavorito(Map<String, dynamic> producto) {
    bool existe = favoritos.any((p) => p['nombre'] == producto['nombre']);
    if (!existe) {
      favoritos.add(producto);
    }
  }

  static void eliminarFavorito(Map<String, dynamic> producto) {
    favoritos.removeWhere((p) => p['nombre'] == producto['nombre']);
  }
}
