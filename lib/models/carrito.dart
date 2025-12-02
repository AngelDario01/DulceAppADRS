class Producto {
  final String nombre;
  final double precio;
  int cantidad;

  Producto(this.nombre, this.precio, {this.cantidad = 1});
}

class Carrito {
  final List<Producto> _items = [];

  List<Producto> get items => _items;

  void agregarProducto(Producto producto) {
    final index = _items.indexWhere((p) => p.nombre == producto.nombre);
    if (index >= 0) {
      _items[index].cantidad += producto.cantidad;
    } else {
      _items.add(producto);
    }
  }

  void eliminarProducto(Producto producto) {
    _items.remove(producto);
  }

  double total() {
    return _items.fold(0, (sum, item) => sum + item.precio * item.cantidad);
  }

  int cantidad() {
    return _items.fold(0, (sum, item) => sum + item.cantidad);
  }

  void limpiar() {
    _items.clear();
  }
}
