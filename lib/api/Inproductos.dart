import 'package:http/http.dart' as http;

Future registraproductos(
  String id_producto,

  String nombre_producto,

  String precio,

  String descripcion,

) async {
  final url = Uri.parse(
    "http://127.0.0.1:5001/api/productos?id_producto=$id_producto&nombre_producto=$nombre_producto&precio=$precio&descripcion=$descripcion",
  );

  final respuesta = await http.get(url);

  if (respuesta.statusCode != 201) {
    throw Exception('Error al registrar producto: ${respuesta.body}');
  }
}