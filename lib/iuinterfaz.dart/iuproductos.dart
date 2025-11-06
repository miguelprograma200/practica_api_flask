import 'package:flutter/material.dart';
import 'package:flutter_api/api/productos.dart';

class productosmostrar {
  mostrarproductos(BuildContext context) {
    return consultaproductos().then((r) {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("Productos")),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return ListTile(
                  title: Text(r[i].id_producto.toString()),
                  subtitle: Text(r[i].nombre_producto),
                  trailing: Text(r[i].precio.toString()),
                );
              },
            ),
          );
        },
      );
    });
  }
}