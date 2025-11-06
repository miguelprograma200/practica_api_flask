import 'dart:convert'; 

import 'package:flutter/foundation.dart'; 

import 'package:http/http.dart' as http; 

 

Future<List<categoria>> consultacategoria() async { 

  final direccion = Uri.parse("http://127.0.0.1:5001/datos/categorias"); 

  final respuesta = await http.get(direccion); 

  return compute(pasarInfo, respuesta.body); 

} 

 

List<categoria> pasarInfo(String respuesta) { 

  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>(); 

 

  return pasar.map<categoria>((json) => categoria.fromJson(json)).toList(); 

} 

class categoria { 

  final id_categoria; 

  final nombre_categoria; 

  final estado; 

 
  categoria({ 

    this.id_categoria, 

    this.nombre_categoria, 

    this.estado, 

  }); 

 

  factory categoria.fromJson(Map<String, dynamic> json) { 

    return categoria( 

      id_categoria: json["id_categoria"], 

      nombre_categoria: json["nombre_categoria"], 

      estado: json["estado"], 

    ); 

  } 

} 