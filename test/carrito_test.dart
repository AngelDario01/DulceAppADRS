import 'package:flutter_test/flutter_test.dart';
import 'package:dulceappadrs/models/carrito.dart';

void main() {
  group('Pruebas unitarias del Carrito de Compras', () {
    test('Debe iniciar vacío', () {
      final carrito = Carrito();

      expect(carrito.cantidad(), 0);
      expect(carrito.total(), 0);
    });

    test('Debe agregar productos correctamente', () {
      final carrito = Carrito();
      final pastel = Producto("Pastel de Chocolate", 150.0);

      carrito.agregarProducto(pastel);

      expect(carrito.cantidad(), 1);
      expect(carrito.total(), 150.0);
    });

    test('Debe calcular el total correctamente con varios productos', () {
      final carrito = Carrito();

      carrito.agregarProducto(Producto("Pastel de Fresa", 180.0));
      carrito.agregarProducto(Producto("Pastel de Vainilla", 120.0));

      expect(carrito.total(), 300.0);
    });

    test('Debe eliminar productos correctamente', () {
      final carrito = Carrito();
      final pastel = Producto("Pastel de Mango", 200.0);

      carrito.agregarProducto(pastel);
      carrito.eliminarProducto(pastel);

      expect(carrito.cantidad(), 0);
      expect(carrito.total(), 0);
    });
  });
}
