import 'package:http/http.dart' as http; 

Future registracategoria( 

  String id_categoria, 

  String nombre_categoria, 

  String estado, 

) async { 

  final direccion = Uri.parse( 
    "http://127.0.0.1:5001/api/categorias?id_categoria=$id_categoria&nombre_categoria=$nombre_categoria&estado=$estado",  
  ); 

  final respuesta = await http.get(direccion); 

  if (respuesta.statusCode != 201) { 

    throw Exception('Error al registrar categoria: ${respuesta.body}'); 

  } 

} 

 