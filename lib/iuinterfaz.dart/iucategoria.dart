import 'package:flutter/material.dart';
import 'package:flutter_api/api/categoria.dart';

class categoriamostrar {
  mostrarcategoria(BuildContext context) {
    return consultacategoria().then((r) {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("Categoria ")),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return ListTile(
                  title: Text(r[i].id_categoria.toString()),
                  subtitle: Text(r[i].nombre_categoria),
                  trailing: Text(r[i].estado.toString()),
                );
              },
            ),
          );
        },
      );
    });
  }
}