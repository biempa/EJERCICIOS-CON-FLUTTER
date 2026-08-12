import 'package:flutter/material.dart';

class Ejercicio6Semaforo extends StatefulWidget {
  const Ejercicio6Semaforo({super.key});

  @override
  State<Ejercicio6Semaforo> createState() => _Ejercicio6SemaforoState();
}

class _Ejercicio6SemaforoState extends State<Ejercicio6Semaforo> {
  String _estadoActual = 'rojo';

  void _cambiarLuz() {
    setState(() {
      if (_estadoActual == 'rojo') {
        _estadoActual = 'verde';
      } else if (_estadoActual == 'verde') {
        _estadoActual = 'amarillo';
      } else {
        _estadoActual = 'rojo';
      }
    });
  }

  Color _getColorLuz(String luz) {
    if (luz == _estadoActual) {
      switch (luz) {
        case 'rojo':
          return Colors.red;
        case 'amarillo':
          return Colors.yellow;
        case 'verde':
          return Colors.green;
      }
    }
    return Colors.grey[300]!;
  }

  String _getMensaje() {
    switch (_estadoActual) {
      case 'rojo':
        return 'Deténgase';
      case 'amarillo':
        return 'Prepárese';
      case 'verde':
        return 'Puede avanzar';
    }
    return '';
  }

  IconData _getIcono() {
    switch (_estadoActual) {
      case 'rojo':
        return Icons.stop;
      case 'amarillo':
        return Icons.warning;
      case 'verde':
        return Icons.directions_car;
    }
    return Icons.traffic;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Semáforo Interactivo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _getColorLuz('rojo'),
                      shape: BoxShape.circle,
                      boxShadow: _estadoActual == 'rojo'
                          ? [
                              BoxShadow(
                                color: Colors.red.withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ]
                          : [],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _getColorLuz('amarillo'),
                      shape: BoxShape.circle,
                      boxShadow: _estadoActual == 'amarillo'
                          ? [
                              BoxShadow(
                                color: Colors.yellow.withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ]
                          : [],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _getColorLuz('verde'),
                      shape: BoxShape.circle,
                      boxShadow: _estadoActual == 'verde'
                          ? [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ]
                          : [],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Icon(
              _getIcono(),
              size: 60,
              color: _estadoActual == 'rojo'
                  ? Colors.red
                  : _estadoActual == 'amarillo'
                      ? Colors.yellow[700]
                      : Colors.green,
            ),
            const SizedBox(height: 20),
            Text(
              _getMensaje(),
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: _estadoActual == 'rojo'
                    ? Colors.red
                    : _estadoActual == 'amarillo'
                        ? Colors.yellow[700]
                        : Colors.green,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _cambiarLuz,
              icon: const Icon(Icons.traffic),
              label: const Text('Cambiar luz'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
