import 'package:flutter/material.dart';
import 'package:flutter_api/api/Incategoria.dart';


final id_categoria = TextEditingController(); 
final nombre_categoria = TextEditingController(); 
final estado = TextEditingController(); 

class registra { 

  void registro(BuildContext context) { 

    showModalBottomSheet( 

      isScrollControlled: true, 

 

      context: context, 

 

      builder: (context) { 

        return Scaffold( 

          appBar: AppBar(title: Text('Registra Una Categoria')), 

 

          body: Padding( 

            padding: const EdgeInsets.all(8.0), 

            child: ListView( 

              children: [ 

                TextFormField( 

                  controller: id_categoria, 

                  decoration: InputDecoration(label: Text('Id')), 

                ), 

                TextFormField( 

                  controller: nombre_categoria, 

                   decoration: InputDecoration(label: Text('Nombre Categoria')), 

                ), 

                TextFormField( 

                  controller: estado, 

                  decoration: InputDecoration( 

                    label: Text('Estado')), 

                ), 

                ElevatedButton.icon( 

                  onPressed: () { 

                    registracategoria( 

                          id_categoria.text, 

                          nombre_categoria.text, 

                          estado.text, 
                        ) 

                        .then((value) { 

                          ScaffoldMessenger.of(context).showSnackBar( 

                            SnackBar( 

                              backgroundColor: Colors.blueAccent, 

                              content: Text('Registro de categoria exitos'), 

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