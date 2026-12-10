import 'package:flutter/material.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);

enum TipoAviso { info, exito, alerta }

void mostrarAviso(
  BuildContext context,
  String mensaje, {
  TipoAviso tipo = TipoAviso.info,
}) {
  final Color fondo = switch (tipo) {
    TipoAviso.exito => _apexGreen,
    TipoAviso.alerta => _apexRed,
    TipoAviso.info => _apexNavy,
  };

  final IconData icono = switch (tipo) {
    TipoAviso.exito => Icons.check_circle_outline,
    TipoAviso.alerta => Icons.warning_amber_rounded,
    TipoAviso.info => Icons.info_outline,
  };

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: fondo,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        content: Row(
          children: [
            Icon(icono, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                mensaje,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
}