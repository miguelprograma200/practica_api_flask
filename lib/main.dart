import 'package:flutter/material.dart';
import 'package:flutter_api/iuinterfaz.dart/iuIncategoria.dart';
import 'package:flutter_api/iuinterfaz.dart/iuInproductos.dart';
import 'package:flutter_api/iuinterfaz.dart/iucategoria.dart';
import 'package:flutter_api/iuinterfaz.dart/iuproductos.dart';

void main() {
  runApp(const ActividadFinalApp());
}

class ActividadFinalApp extends StatelessWidget {
  const ActividadFinalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practica Api',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text('Api', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      drawer: Drawer(
        child: Column(
          children: [
            
            const DrawerHeader(
              child: Text(
                'MENU',
                style: TextStyle(color: Colors.blue, fontSize: 20),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.category, color: Colors.orange),
              title: const Text("Ver Categoria"),
              onTap: () {
                categoriamostrar().mostrarcategoria(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.shopping_bag,
                color: Colors.blue,),
              title: const Text("Ver productos"),
              onTap: () {
                productosmostrar().mostrarproductos(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.add_box, color: Colors.blue,),
              title: const Text("Registrar productos"),
              onTap: () {
                registrapro().registropro(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.add_shopping_cart, color: Colors.green),
              title: const Text("Registrar categorias"),
              onTap: () {
                registra().registro(context);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           
            const Icon(Icons.inventory_2, size: 120, color: Colors.lightBlue),
            const SizedBox(height: 20),
            const Text(
              'Usa el menú para ver y registrar Productos y Categorias',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}