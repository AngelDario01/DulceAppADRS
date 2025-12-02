import 'package:flutter/material.dart';
import 'pago_tarjeta_screen.dart';
import 'pago_paypal_screen.dart';
import 'pago_oxxo_screen.dart';
import 'pago_efectivo_screen.dart';
import 'pago_transferencia_screen.dart';

class MetodoPagoScreen extends StatelessWidget {
  const MetodoPagoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.red,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Método de Pago",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          _MetodoCard(
            icon: Icons.credit_card,
            title: "Tarjeta de Crédito / Débito",
            subtitle: "Visa, Mastercard",
            color: Colors.red,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PagoTarjetaScreen(),
                ),
              );
            },
          ),
          _MetodoCard(
            icon: Icons.account_balance_wallet,
            title: "PayPal",
            subtitle: "Paga con tu cuenta PayPal",
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PagoPaypalScreen(),
                ),
              );
            },
          ),
          _MetodoCard(
            icon: Icons.store,
            title: "Pago en OXXO",
            subtitle: "Genera un código para pagar",
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PagoOxxoScreen()),
              );
            },
          ),
          _MetodoCard(
            icon: Icons.money,
            title: "Efectivo",
            subtitle: "Pagar al recibir el pedido",
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PagoEfectivoScreen(),
                ),
              );
            },
          ),
          _MetodoCard(
            icon: Icons.account_balance,
            title: "Transferencia bancaria",
            subtitle: "SPEI / Depósito",
            color: Colors.purple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PagoTransferenciaScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MetodoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _MetodoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
