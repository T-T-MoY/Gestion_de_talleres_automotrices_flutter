// PARTE DE: Richy — TODO: ListView.builder conectado a Cliente.listaRAM + filtro por CI.

import 'package:flutter/material.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _grisTexto = Color(0xFF6B7280);

class ListaClientes extends StatelessWidget {
  const ListaClientes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Clientes')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: const BoxDecoration(
                  color: _apexNavy,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.people_outline,
                  size: 52,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Pantalla: ListaClientes',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: _apexNavy,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Archivo: lib/screens/lista_clientes.dart',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: _grisTexto),
              ),
              const SizedBox(height: 18),
              const Text(
                '👤 Parte de: Richy',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _apexRed,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Aquí irá: ListView.builder conectado a Cliente.listaRAM + filtro por CI',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.45,
                  color: Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/nuevo-cliente'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: _apexNavy,
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('+ Registrar Nuevo Cliente'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
