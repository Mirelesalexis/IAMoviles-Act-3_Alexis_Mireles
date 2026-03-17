import 'package:flutter/material.dart';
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
      // Configuración de Rutas Nombradas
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
        title: const Text("Domino's Pizza - Inicio", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF005491), // Azul Domino's
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFE31837)), // Rojo Domino's
              accountName: const Text(
                "Domino's Pizza",
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: Colors.white, // Letras blancas
                  fontSize: 18
                ),
              ),
              accountEmail: const Text(
                "sucursal.centro@dominos.com\nTel: 800-366-4667\nAv. Reforma #456, Col. Centro",
                style: TextStyle(color: Colors.white), // Letras blancas
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                backgroundImage: AssetImage(
                  'assets/images/icono_dominos.png',
                ),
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant_menu, size: 100, color: Color(0xFF005491)),
            SizedBox(height: 20),
            Text(
              "Bienvenido a la App Oficial",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  ListTile _crearItem(BuildContext context, IconData icono, String nombre, String ruta) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF005491)),
      title: Text(nombre, style: const TextStyle(fontSize: 16)),
      onTap: () {
        Navigator.pop(context); // Cierra el Drawer
        Navigator.pushNamed(context, ruta); // Navega por nombre
      },
    );
  }
}