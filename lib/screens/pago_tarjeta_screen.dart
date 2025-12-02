import 'package:flutter/material.dart';

class PagoTarjetaScreen extends StatefulWidget {
  const PagoTarjetaScreen({super.key});

  @override
  State<PagoTarjetaScreen> createState() => _PagoTarjetaScreenState();
}

class _PagoTarjetaScreenState extends State<PagoTarjetaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _numeroController = TextEditingController();
  final _nombreController = TextEditingController();
  final _fechaController = TextEditingController();
  final _cvvController = TextEditingController();

  void _validarPago() {
    if (_formKey.currentState!.validate()) {
      // Aquí normalmente iría la integración con la API de pago
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Pago realizado con éxito")));

      // Opcional: regresar a la pantalla principal
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pagar con Tarjeta"),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Número de tarjeta
              TextFormField(
                controller: _numeroController,
                decoration: const InputDecoration(
                  labelText: "Número de tarjeta",
                  prefixIcon: Icon(Icons.credit_card),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                maxLength: 16,
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return "Ingresa el número de tarjeta";
                  if (value.length != 16)
                    return "El número de tarjeta debe tener 16 dígitos";
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Nombre del titular
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: "Nombre del titular",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return "Ingresa el nombre del titular";
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Fecha y CVV
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _fechaController,
                      decoration: const InputDecoration(
                        labelText: "MM/AA",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return "Ingresa MM/AA";
                        if (value.length != 4)
                          return "Formato MM/AA incorrecto";
                        int mm = int.tryParse(value.substring(0, 2)) ?? 0;
                        int aa = int.tryParse(value.substring(2, 4)) ?? -1;
                        if (mm < 1 || mm > 12 || aa < 0)
                          return "Fecha inválida";
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: TextFormField(
                      controller: _cvvController,
                      decoration: const InputDecoration(
                        labelText: "CVV",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      maxLength: 3,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return "Ingresa el CVV";
                        if (value.length != 3)
                          return "CVV debe tener 3 dígitos";
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const Spacer(),

              ElevatedButton(
                onPressed: _validarPago,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 60,
                    vertical: 15,
                  ),
                ),
                child: const Text(
                  "Confirmar Pago",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
