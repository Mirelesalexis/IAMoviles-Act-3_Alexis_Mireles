import 'package:flutter/material.dart';
// Asegúrate de que estos archivos existan en tu carpeta LasPaginas
import 'LasPaginas/pizzas.dart';
import 'LasPaginas/bebidas.dart';
import 'LasPaginas/comida.dart';
import 'LasPaginas/sucursales.dart';

void main() => runApp(const DominosApp());

class DominosApp extends StatelessWidget {
  const DominosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Domino's App",
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaInicio(),
        '/pizzas': (context) => const PizzasPage(),
        '/bebidas': (context) => const BebidasPage(),
        '/comida': (context) => const ComidaPage(),
        '/sucursales': (context) => const SucursalesPage(),
      },
    );
  }
}

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Domino's Pizza", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF005491), // Azul oficial
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFE31837)), // Rojo oficial
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                backgroundImage: NetworkImage(
                  'https://raw.githubusercontent.com/Mirelesalexis/imagen-dominos/refs/heads/main/Icono%20Dominos.png',
                ),
              ),
              accountName: const Text(
                "Domino's Pizza",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              // CORRECCIÓN: Usamos Column para que el texto no se corte
              accountEmail: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Text("sucursal.centro@dominos.com", 
                    style: TextStyle(color: Colors.white, fontSize: 12)),
                  Text("Tel: 800-366-4667", 
                    style: TextStyle(color: Colors.white, fontSize: 12)),
                  Text("Av. Reforma #456, Col. Centro", 
                    style: TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            ),
            _crearItem(context, Icons.local_pizza, "Pizzas", '/pizzas'),
            _crearItem(context, Icons.local_drink, "Bebidas", '/bebidas'),
            _crearItem(context, Icons.fastfood, "Más comida", '/comida'),
            _crearItem(context, Icons.store, "Sucursales", '/sucursales'),
          ],
        ),
      ),
      body: const Center(
        child: Text("Bienvenido a la App Oficial", style: TextStyle(fontSize: 18)),
      ),
    );
  }

  ListTile _crearItem(BuildContext context, IconData icono, String nombre, String ruta) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF005491)),
      title: Text(nombre),
      onTap: () {
        Navigator.pop(context); // Cierra el drawer
        Navigator.pushNamed(context, ruta);
      },
    );
  }
}
