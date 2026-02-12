import 'package:flutter/material.dart';

void main() => runApp(const AppAlaburger());

// Definimos el color principal para el AppBar
const Color kElegantBlue = Color(0xFF0D47A1);

class AppAlaburger extends StatelessWidget {
  const AppAlaburger({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alaburger',
      home: Empleados(),
    );
  }
}

class Empleados extends StatelessWidget {
  const Empleados({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      // Cuerpo con la lista manual de 5 elementos en tonos azules
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          // Elemento 1: Azul Intenso
          ListTile(
            tileColor: Colors.blue[900],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            leading: const Icon(Icons.person, color: Colors.white),
            title: const Text('Usuario Principal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: const Text('Administrador de cuenta', style: TextStyle(color: Colors.white70)),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
          ),
          const SizedBox(height: 10),

          // Elemento 2: Azul Estándar
          ListTile(
            tileColor: Colors.blue[700],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            leading: const Icon(Icons.settings, color: Colors.white),
            title: const Text('Configuración', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: const Text('Ajustes del sistema', style: TextStyle(color: Colors.white70)),
            trailing: const Icon(Icons.tune, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // Elemento 3: Azul Brillante
          ListTile(
            tileColor: Colors.blue[500],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            leading: const Icon(Icons.notifications, color: Colors.white),
            title: const Text('Notificaciones', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: const Text('3 mensajes nuevos', style: TextStyle(color: Colors.white70)),
            trailing: const Icon(Icons.circle, color: Colors.orange, size: 12),
          ),
          const SizedBox(height: 10),

          // Elemento 4: Azul Claro
          ListTile(
            tileColor: Colors.blue[300],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            leading: const Icon(Icons.cloud, color: Colors.indigo),
            title: const Text('Almacenamiento', style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
            subtitle: const Text('Sincronizado hace 2 min', style: TextStyle(color: Colors.indigo)),
            trailing: const Icon(Icons.cloud_done, color: Colors.indigo),
          ),
          const SizedBox(height: 10),

          // Elemento 5: Azul Muy Claro
          ListTile(
            tileColor: Colors.blue[100],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            leading: const Icon(Icons.star, color: Colors.blueAccent),
            title: const Text('Favoritos', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
            subtitle: const Text('Ver elementos guardados', style: TextStyle(color: Colors.blue)),
            trailing: const Icon(Icons.bookmark_border, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}

// Función que construye el AppBar personalizado
PreferredSizeWidget _buildAppBar() {
  return AppBar(
    backgroundColor: kElegantBlue,
    elevation: 0,
    title: const Text(
      'Alaburger',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    ),
    centerTitle: true,
    leading: IconButton(
      icon: const Icon(Icons.lunch_dining, color: Colors.white),
      onPressed: () {},
    ),
    actions: [
      IconButton(
        icon: const Icon(Icons.fastfood, color: Colors.white),
        onPressed: () {},
        tooltip: 'Combos',
      ),
      IconButton(
        icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
        onPressed: () {},
        tooltip: 'Carrito',
      ),
      IconButton(
        icon: const Icon(Icons.notifications_none, color: Colors.white),
        onPressed: () {},
        tooltip: 'Promociones',
      ),
    ],
  );
}