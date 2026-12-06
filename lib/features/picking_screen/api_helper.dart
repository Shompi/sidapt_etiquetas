import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiPicking {
  final int listaPicking;
  final String responsable;

  /// Formato: "YYYY-MM-DD"
  final String fechaPicking;
  final String codigoCliente;
  final String cliente;
  final String oc;
  final String codigo;
  final String descripcion;
  final String bodega;
  final num precioPromedio;
  final num cantidadTotal;

  /// Cantidad liberada del stock para el item
  final num liberado;

  /// Cantidad pickeada por el operario (registrada por WMS)
  final num pickeado;

  const ApiPicking({
    required this.listaPicking,
    required this.responsable,
    required this.fechaPicking,
    required this.codigoCliente,
    required this.cliente,
    required this.oc,
    required this.codigo,
    required this.descripcion,
    required this.bodega,
    required this.precioPromedio,
    required this.cantidadTotal,
    required this.liberado,
    required this.pickeado,
  });

  factory ApiPicking.fromJson(Map<String, dynamic> json) => ApiPicking(
    listaPicking: json['ListaPicking'] as int,
    responsable: json['Responsable'] as String,
    fechaPicking: json['FechaPicking'] as String,
    codigoCliente: json['CodigoCliente'] as String,
    cliente: json['Cliente'] as String,
    oc: json['OC'] as String,
    codigo: json['Codigo'] as String,
    descripcion: json['Descripcion'] as String,
    bodega: json['Bodega'] as String,
    precioPromedio: json['PrecioPromedio'] as num,
    cantidadTotal: json['CantidadTotal'] as num,
    liberado: json['Liberado'] as num,
    pickeado: json['Pickeado'] as num,
  );
}

class SidaptApi {
  static const _baseUrl = 'https://do.sidapt.cl/api/fiscalizacion/picking/';
  static const _username = String.fromEnvironment('API_USERNAME');
  static const _password = String.fromEnvironment('API_PASSWORD');

  static final _authHeader =
      'Basic ${base64Encode(utf8.encode('$_username:$_password'))}';

  static Future<List<ApiPicking>?> getListaDePicking(int picking) async {
    assert(
      _username.isNotEmpty && _password.isNotEmpty,
      'Faltan API_USERNAME / API_PASSWORD. Ejecuta con --dart-define-from-file=env.json',
    );

    final response = await http.get(
      Uri.parse('$_baseUrl$picking'),
      headers: {'Authorization': _authHeader},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
      return data
          .map((e) => ApiPicking.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      debugPrint(
        'No se pudo obtener información del picking $picking. '
        'Código de estado: ${response.statusCode}',
      );
      return null;
    }
  }
}
