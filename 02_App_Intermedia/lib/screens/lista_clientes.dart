// PARTE DE: Richy — ListaClientes: ListView.builder conectado a Cliente.listaRAM + filtro por CI o nombre.

import 'package:flutter/material.dart';

import '../models/cliente.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class ListaClientes extends StatefulWidget {
  const ListaClientes({super.key});

  @override
  State<ListaClientes> createState() => _ListaClientesState();
}

class _ListaClientesState extends State<ListaClientes> {
  final TextEditingController _busquedaController = TextEditingController();
  String _consulta = '';

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  List<Cliente> get _clientesFiltrados {
    final texto = _consulta.trim().toLowerCase();
    if (texto.isEmpty) {
      return Cliente.listaRAM;
    }
    return Cliente.listaRAM.where((c) {
      return c.ci.toLowerCase().contains(texto) ||
          c.nombre.toLowerCase().contains(texto);
    }).toList();
  }

  Future<void> _abrirNuevoCliente() async {
    await Navigator.pushNamed(context, '/nuevo-cliente');
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = Cliente.listaRAM.length;
    final filtrados = _clientesFiltrados;

    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(
        leadingWidth: 86,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10, top: 8, bottom: 8),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () => Navigator.pop(context),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back_ios_new, size: 12, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Inicio',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        title: const Text('Clientes del Taller'),
      ),
      body: Column(
        children: [
          // Buscador por CI o nombre
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: TextField(
              controller: _busquedaController,
              onChanged: (valor) {
                setState(() {
                  _consulta = valor;
                });
              },
              decoration: InputDecoration(
                hintText: 'Buscar cliente por CI o nombre...',
                hintStyle: const TextStyle(fontSize: 14, color: _grisTexto),
                prefixIcon: const Icon(Icons.search, color: _grisTexto),
                suffixIcon: _consulta.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, color: _grisTexto),
                        onPressed: () {
                          _busquedaController.clear();
                          setState(() {
                            _consulta = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: _grisBorde),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: _grisBorde),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: _apexNavy, width: 1.5),
                ),
              ),
            ),
          ),

          // Lista de clientes
          Expanded(
            child: filtrados.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            total == 0
                                ? Icons.people_outline
                                : Icons.search_off,
                            size: 52,
                            color: _grisTexto.withValues(alpha: 0.45),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            total == 0
                                ? 'No hay clientes en RAM'
                                : 'No se encontraron clientes',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: _apexNavy,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            total == 0
                                ? 'Registra un nuevo cliente con el botón inferior.'
                                : 'Prueba con otro número de CI o nombre.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              color: _grisTexto,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    itemCount: filtrados.length,
                    itemBuilder: (context, index) {
                      final cliente = filtrados[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: _grisBorde),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: _apexNavy.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.person_outline,
                                color: _apexNavy,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cliente.nombre,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: _apexNavy,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'CI: ${cliente.ci} • Cel: ${cliente.celular}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: _grisTexto,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),

          // Botón inferior + pie informativo
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: _grisBorde)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: _abrirNuevoCliente,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _apexRed,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    '+ Registrar Nuevo Cliente',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'ListView.builder conectado a Cliente.listaRAM ($total en RAM)',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11, color: _grisTexto),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
