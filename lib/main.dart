import 'package:flutter/material.dart';
import 'exercises/ejercicio1_tarjeta_presentacion.dart';
import 'exercises/ejercicio2_contador_personas.dart';
import 'exercises/ejercicio3_calculadora_edad.dart';
import 'exercises/ejercicio4_calculadora_propinas.dart';
import 'exercises/ejercicio5_conversor_temperatura.dart';
import 'exercises/ejercicio6_semaforo.dart';
import 'exercises/ejercicio7_registro_estudiante.dart';
import 'exercises/ejercicio8_lista_compras.dart';
import 'exercises/ejercicio9_catalogo_productos.dart';
import 'exercises/ejercicio10_tareas_pendientes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicios Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú de Ejercicios Flutter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildMenuCard(
            context,
            '1. Tarjeta de Presentación',
            'Muestra datos personales con diseño organizado',
            Icons.person,
            const Ejercicio1TarjetaPresentacion(),
          ),
          _buildMenuCard(
            context,
            '2. Contador de Personas',
            'Lleva el conteo de personas en un lugar',
            Icons.people,
            const Ejercicio2ContadorPersonas(),
          ),
          _buildMenuCard(
            context,
            '3. Calculadora de Edad',
            'Calcula la edad a partir del año de nacimiento',
            Icons.cake,
            const Ejercicio3CalculadoraEdad(),
          ),
          _buildMenuCard(
            context,
            '4. Calculadora de Propinas',
            'Calcula propina y total a pagar en restaurante',
            Icons.restaurant,
            const Ejercicio4CalculadoraPropinas(),
          ),
          _buildMenuCard(
            context,
            '5. Conversor de Temperatura',
            'Convierte entre Celsius y Fahrenheit',
            Icons.thermostat,
            const Ejercicio5ConversorTemperatura(),
          ),
          _buildMenuCard(
            context,
            '6. Semáforo Interactivo',
            'Simula el funcionamiento de un semáforo',
            Icons.traffic,
            const Ejercicio6Semaforo(),
          ),
          _buildMenuCard(
            context,
            '7. Registro de Estudiante',
            'Formulario para registrar datos de estudiante',
            Icons.school,
            const Ejercicio7RegistroEstudiante(),
          ),
          _buildMenuCard(
            context,
            '8. Lista de Compras',
            'Registra productos para comprar',
            Icons.shopping_cart,
            const Ejercicio8ListaCompras(),
          ),
          _buildMenuCard(
            context,
            '9. Catálogo de Productos',
            'Muestra un catálogo de productos con detalles',
            Icons.inventory_2,
            const Ejercicio9CatalogoProductos(),
          ),
          _buildMenuCard(
            context,
            '10. Tareas Pendientes',
            'Administra tareas personales con prioridades',
            Icons.task_alt,
            const Ejercicio10TareasPendientes(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Widget destination,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
      ),
    );
  }
}
