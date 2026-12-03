// PARTE DE: Beymar — ListaVehiculos: ListView.builder desde Vehiculo.listaRAM.

import 'package:flutter/material.dart';

import '../models/cliente.dart';
import '../models/vehiculo.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class ListaVehiculos extends StatefulWidget {
  const ListaVehiculos({super.key});

  @override
  State<ListaVehiculos> createState() => _ListaVehiculosState();
}

class _ListaVehiculosState extends State<ListaVehiculos> {
  Future<void> _abrirNuevoVehiculo() async {
    await Navigator.pushNamed(context, '/nuevo-vehiculo');
    if (mounted) {
      setState(() {});
    }
  }

  Cliente? _buscarDueno(String ci) {
    for (final cliente in Cliente.listaRAM) {
      if (cliente.ci == ci) {
        return cliente;
      }
    }
    return null;
  }

  Widget _botonInicio(BuildContext context) {
    return Padding(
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
    );
  }

  Widget _tarjetaVehiculo(Vehiculo vehiculo) {
    final Cliente? dueno = _buscarDueno(vehiculo.ciDueno);
    final String textoDueno = dueno != null
        ? '${dueno.nombre} • CI ${dueno.ci}'
        : 'Sin dueño registrado • CI ${vehiculo.ciDueno}';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _grisBorde),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _apexNavy.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.directions_car_outlined,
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
                  vehiculo.placa,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _apexNavy,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${vehiculo.marca} ${vehiculo.modelo}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Año ${vehiculo.anio} • ${vehiculo.km} km',
                  style: const TextStyle(fontSize: 11, color: _grisTexto),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: 14,
                      color: dueno != null ? _apexGreen : _apexRed,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        textoDueno,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: dueno != null ? _apexGreen : _apexRed,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _estadoVacio() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.directions_car_outlined,
              size: 52,
              color: _grisTexto.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 12),
            Text(
              'Aún no hay vehículos registrados',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: _apexNavy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Registra un vehículo para asociarlo con su dueño.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: _grisTexto),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int total = Vehiculo.listaRAM.length;

    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(
        leadingWidth: 86,
        leading: _botonInicio(context),
        title: const Text('Vehículos Vinculados'),
      ),
      body: Column(
        children: [
          Expanded(
            child: total == 0
                ? _estadoVacio()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    itemCount: total,
                    itemBuilder: (context, index) {
                      return _tarjetaVehiculo(Vehiculo.listaRAM[index]);
                    },
                  ),
          ),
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
                  onPressed: _abrirNuevoVehiculo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _apexRed,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    '+ Registrar Nuevo Vehículo',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$total ${total == 1 ? 'vehículo registrado' : 'vehículos registrados'}',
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
