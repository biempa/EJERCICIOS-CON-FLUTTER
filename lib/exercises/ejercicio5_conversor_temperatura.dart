import 'package:flutter/material.dart';

class Ejercicio5ConversorTemperatura extends StatefulWidget {
  const Ejercicio5ConversorTemperatura({super.key});

  @override
  State<Ejercicio5ConversorTemperatura> createState() => _Ejercicio5ConversorTemperaturaState();
}

class _Ejercicio5ConversorTemperaturaState extends State<Ejercicio5ConversorTemperatura> {
  final TextEditingController _temperaturaController = TextEditingController();
  String _tipoConversion = 'Celsius a Fahrenheit';
  String _resultado = '';
  String _mensajeError = '';

  void _convertirTemperatura() {
    String tempStr = _temperaturaController.text.trim();
    double? temperatura = double.tryParse(tempStr);

    if (temperatura == null) {
      setState(() {
        _mensajeError = 'Error: El campo debe contener un número válido';
        _resultado = '';
      });
      return;
    }

    setState(() {
      _mensajeError = '';
      double resultado;

      if (_tipoConversion == 'Celsius a Fahrenheit') {
        resultado = (temperatura * 9 / 5) + 32;
        _resultado = '${resultado.toStringAsFixed(2)} °F';
      } else {
        resultado = (temperatura - 32) * 5 / 9;
        _resultado = '${resultado.toStringAsFixed(2)} °C';
      }
    });
  }

  void _cambiarTipoConversion(String? valor) {
    setState(() {
      _tipoConversion = valor!;
      _resultado = '';
      _mensajeError = '';
    });
  }

  @override
  void dispose() {
    _temperaturaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de Temperatura'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _temperaturaController,
              decoration: const InputDecoration(
                labelText: 'Temperatura',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.thermostat),
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _tipoConversion,
              decoration: const InputDecoration(
                labelText: 'Tipo de conversión',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.swap_vert),
              ),
              items: const [
                DropdownMenuItem(value: 'Celsius a Fahrenheit', child: Text('Celsius a Fahrenheit')),
                DropdownMenuItem(value: 'Fahrenheit a Celsius', child: Text('Fahrenheit a Celsius')),
              ],
              onChanged: _cambiarTipoConversion,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _convertirTemperatura,
              icon: const Icon(Icons.sync_alt),
              label: const Text('Convertir'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
            const SizedBox(height: 30),
            if (_mensajeError.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.red[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red),
                ),
                child: Text(
                  _mensajeError,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.red[900],
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            if (_resultado.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Resultado:',
                      style: TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _resultado,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
