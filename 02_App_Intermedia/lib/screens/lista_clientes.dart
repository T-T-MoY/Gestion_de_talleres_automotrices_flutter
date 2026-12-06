// PARTE DE: Richy — ListaClientes: búsqueda por nombre/CI y alta de clientes.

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
  String _busqueda = '';

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  Future<void> _abrirNuevoCliente() async {
    final registrado = await Navigator.pushNamed<bool>(
      context,
      '/nuevo-cliente',
    );
    if (!mounted) {
      return;
    }

    setState(() {
      // Refresca la lista y quita el filtro para que se vea el nuevo cliente.
      if (registrado == true) {
        _busquedaController.clear();
        _busqueda = '';
      }
    });
  }

  /// Clientes de [Cliente.listaRAM] filtrados por nombre o CI.
  List<Cliente> get _clientesFiltrados {
    final consulta = _normalizar(_busqueda.trim());
    if (consulta.isEmpty) {
      return Cliente.listaRAM;
    }

    return Cliente.listaRAM.where((cliente) {
      return _normalizar(cliente.nombre).contains(consulta) ||
          cliente.ci.contains(consulta);
    }).toList();
  }

  /// Minúsculas y sin tildes, para que "lucia" encuentre a "Lucía".
  String _normalizar(String texto) {
    const acentos = 'áéíóúüñ';
    const sinAcentos = 'aeiouun';
    var resultado = texto.toLowerCase();

    for (var i = 0; i < acentos.length; i++) {
      resultado = resultado.replaceAll(acentos[i], sinAcentos[i]);
    }

    return resultado;
  }

  void _limpiarBusqueda() {
    _busquedaController.clear();
    setState(() {
      _busqueda = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final clientes = _clientesFiltrados;
    final total = Cliente.listaRAM.length;
    final buscando = _busqueda.trim().isNotEmpty;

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
          // Buscador por nombre o CI
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: TextField(
              controller: _busquedaController,
              onChanged: (valor) {
                setState(() {
                  _busqueda = valor;
                });
              },
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o CI',
                hintStyle: const TextStyle(fontSize: 13, color: _grisTexto),
                prefixIcon: const Icon(
                  Icons.search,
                  color: _grisTexto,
                  size: 21,
                ),
                suffixIcon: buscando
                    ? IconButton(
                        tooltip: 'Limpiar búsqueda',
                        onPressed: _limpiarBusqueda,
                        icon: const Icon(
                          Icons.close,
                          size: 18,
                          color: _grisTexto,
                        ),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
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
            child: clientes.isEmpty
                ? _estadoVacio(buscando: buscando)
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    itemCount: clientes.length,
                    itemBuilder: (context, index) {
                      final cliente = clientes[index];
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

          // Botón de registro y cantidad de clientes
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
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  buscando
                      ? '${clientes.length} de $total ${total == 1 ? 'cliente' : 'clientes'}'
                      : '$total ${total == 1 ? 'cliente registrado' : 'clientes registrados'}',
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

  Widget _estadoVacio({required bool buscando}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              buscando ? Icons.search_off_rounded : Icons.people_outline,
              size: 52,
              color: _grisTexto.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 12),
            Text(
              buscando
                  ? 'No se encontraron clientes'
                  : 'Aún no hay clientes registrados',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: _apexNavy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              buscando
                  ? 'Prueba con otro nombre o CI.'
                  : 'Registra un cliente para empezar.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: _grisTexto),
            ),
          ],
        ),
      ),
    );
  }
}
