import 'package:flutter/material.dart';
import 'package:flutter_api/api/Inproductos.dart';



final id_producto = TextEditingController(); 

final nombre_producto = TextEditingController(); 

final precio = TextEditingController(); 

final descripcion = TextEditingController(); 

class registrapro { 

  void registropro(BuildContext context) { 

    showModalBottomSheet( 

      isScrollControlled: true, 

      context: context, 


      builder: (context) { 

        return Scaffold( 

          appBar: AppBar(title: Text('Registro de clientes ')), 

          body: Padding( 

            padding: const EdgeInsets.all(8.0), 

            child: ListView( 

              children: [ 

                TextFormField( 

                  controller: id_producto, 

                  decoration: InputDecoration(label: Text('Id')), 

                ), 

                TextFormField( 

                  controller: nombre_producto, 

                  decoration: InputDecoration(label: Text('Nombre')), 

                ), 

                TextFormField( 

                  controller: precio, 

                  decoration: InputDecoration( 

                    label: Text('Precio'), 

                  ), 

                ), 

                TextFormField( 

                  controller: descripcion, 

                  decoration: InputDecoration(label: Text('Descripcion')), 

                ), 

                ElevatedButton.icon( 

                  onPressed: () { 

                    registraproductos( 

                          id_producto.text, 

                          nombre_producto.text, 

                          precio.text, 

                          descripcion.text, 
                        ) 

                        .then((value) { 

                          ScaffoldMessenger.of(context).showSnackBar( 

                            SnackBar( 

                              backgroundColor: Colors.blueAccent, 

                              content: Text('Registro de producto exitoso'), 

                            ), 

                          ); 

                        }) 

                        .catchError((e) { 

                          ScaffoldMessenger.of( 

                            context, 

                          ).showSnackBar(SnackBar(content: Text('Error: $e'))); 

                        }); 

                    Navigator.pop(context); 

                  }, 

                  icon: Icon(Icons.save), 

                  label: Text('Registrar'), 

                ), 

              ], 

            ), 

          ), 

        ); 

      }, 

    ); 

  } 

} 