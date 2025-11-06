import 'dart:convert'; 

import 'package:flutter/foundation.dart'; 

import 'package:http/http.dart' as http; 

Future<List<productos>> consultaproductos() async { 

  final direccion = Uri.parse("http://127.0.0.1:5001/datos/productos"); 

  final respuesta = await http.get(direccion); 

  return compute(pasarInfo, respuesta.body); 

} 

List<productos> pasarInfo(String respuesta) { 

  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>(); 

  return pasar.map<productos>((json) => productos.fromJson(json)).toList(); 

} 

class productos { 

  final id_producto; 

  final nombre_producto; 

  final precio;

  final descripcion; 

  productos({ 

    this.id_producto, 

    this.nombre_producto, 

    this.precio,

    this.descripcion, 

  }); 

  factory productos.fromJson(Map<String, dynamic> json) { 

    return productos( 

      id_producto: json["id_producto"], 

      nombre_producto: json["nombre_producto"], 

      precio: json["precio"],

      descripcion: json["descripcion"], 

    ); 

  } 

} 