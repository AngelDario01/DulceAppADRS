import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter/services.dart';

class PagoOxxoScreen extends StatelessWidget {
  const PagoOxxoScreen({super.key});

  String generarCodigo() {
    final rnd = Random();
    return List.generate(10, (_) => rnd.nextInt(10)).join();
  }

  void _copiarCodigo(BuildContext context, String codigo) {
    Clipboard.setData(ClipboardData(text: codigo));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Código copiado al portapapeles")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final codigo = generarCodigo();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pago en OXXO"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.store, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            const Text(
              "Lleva este código a cualquier tienda OXXO para realizar el pago",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              codigo,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => _copiarCodigo(context, codigo),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 15,
                ),
              ),
              child: const Text(
                "Copiar Código",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
