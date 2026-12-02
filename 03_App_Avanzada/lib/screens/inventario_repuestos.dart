import 'package:flutter/material.dart';
import '../models/repuesto.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class InventarioRepuestos extends StatefulWidget {
  const InventarioRepuestos({super.key});

  @override
  State<InventarioRepuestos> createState() =>
      _InventarioRepuestosState();
}

class _InventarioRepuestosState
    extends State<InventarioRepuestos> {
  void _aumentarStock(Repuesto repuesto) {
    setState(() {
      repuesto.stock++;
    });
  }

  void _disminuirStock(Repuesto repuesto) {
    if (repuesto.stock > 0) {
      setState(() {
        repuesto.stock--;
      });
    }
  }

  String _moneda(double valor) {
    return 'Bs. ${valor.toStringAsFixed(2)}';
  }

  Widget _indicador({
    required String titulo,
    required String valor,
    required IconData icono,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _grisBorde),
      ),
      child: Column(
        children: [
          Icon(icono, color: color, size: 26),
          const SizedBox(height: 8),
          Text(
            valor,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _grisTexto,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _botonStock({
    required IconData icono,
    required VoidCallback? accion,
    required Color color,
  }) {
    return SizedBox(
      width: 48,
      height: 48,
      child: OutlinedButton(
        onPressed: accion,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          foregroundColor: color,
          disabledForegroundColor: Colors.grey,
          side: BorderSide(
            color: accion == null ? _grisBorde : color,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Icon(icono, size: 20),
      ),
    );
  }

  Widget _tarjetaRepuesto(Repuesto repuesto) {
    final bool alerta = repuesto.stockBajo;
    final Color estadoColor = alerta ? _apexRed : _apexGreen;

    final String estadoTexto = repuesto.stock == 0
        ? 'SIN STOCK'
        : alerta
            ? 'STOCK BAJO'
            : 'DISPONIBLE';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: alerta ? _apexRed : _grisBorde,
          width: alerta ? 1.3 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: _apexBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.build_outlined,
                  color: _apexNavy,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      repuesto.nombre,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _apexNavy,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${_moneda(repuesto.precio)} / unidad',
                      style: const TextStyle(
                        color: _grisTexto,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: alerta
                            ? const Color(0xFFFEE2E2)
                            : const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        estadoTexto,
                        style: TextStyle(
                          color: estadoColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: _grisBorde),
          const SizedBox(height: 10),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Stock actual',
                  style: TextStyle(
                    color: _grisTexto,
                    fontSize: 13,
                  ),
                ),
              ),
              _botonStock(
                icono: Icons.remove,
                accion: repuesto.stock > 0
                    ? () => _disminuirStock(repuesto)
                    : null,
                color: _apexRed,
              ),
              SizedBox(
                width: 48,
                child: Text(
                  '${repuesto.stock}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: estadoColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _botonStock(
                icono: Icons.add,
                accion: () => _aumentarStock(repuesto),
                color: _apexNavy,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _apexBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Valor en inventario',
                    style: TextStyle(
                      color: _grisTexto,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  _moneda(repuesto.valorizacion),
                  style: const TextStyle(
                    color: _apexNavy,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalAlertas = Repuesto.totalAlertas;

    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(
        title: const Text('Inventario de Repuestos'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _apexNavy,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        color: Colors.white70,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'VALORIZACIÓN TOTAL',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _moneda(Repuesto.valorTotal),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Valor actual del inventario del taller',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _indicador(
                    titulo: 'Productos',
                    valor: '${Repuesto.listaRAM.length}',
                    icono: Icons.category_outlined,
                    color: _apexNavy,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _indicador(
                    titulo: 'Unidades',
                    valor: '${Repuesto.totalUnidades}',
                    icono: Icons.inventory_outlined,
                    color: _apexGreen,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _indicador(
                    titulo: 'Alertas',
                    valor: '$totalAlertas',
                    icono: Icons.warning_amber_rounded,
                    color: _apexRed,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            if (totalAlertas > 0)
              Container(
                margin: const EdgeInsets.only(bottom: 18),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: _apexRed,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Hay $totalAlertas repuesto(s) '
                        'con stock de 3 unidades o menos.',
                        style: const TextStyle(
                          color: _apexRed,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const Text(
              'REPUESTOS DISPONIBLES',
              style: TextStyle(
                color: _apexNavy,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 14),
            ...Repuesto.listaRAM.map(
              (repuesto) => _tarjetaRepuesto(repuesto),
            ),
            const SizedBox(height: 8),
            const Text(
              'Los cambios se almacenan temporalmente '
              'en memoria RAM.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _grisTexto,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
