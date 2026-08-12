import 'package:flutter/material.dart';

class Ejercicio4CalculadoraPropinas extends StatefulWidget {
  const Ejercicio4CalculadoraPropinas({super.key});

  @override
  State<Ejercicio4CalculadoraPropinas> createState() => _Ejercicio4CalculadoraPropinasState();
}

class _Ejercicio4CalculadoraPropinasState extends State<Ejercicio4CalculadoraPropinas> {
  final TextEditingController _montoController = TextEditingController();
  double _porcentajePropina = 10.0;
  double _valorPropina = 0.0;
  double _totalPagar = 0.0;
  String _mensajeError = '';

  void _calcularPropina() {
    String montoStr = _montoController.text.trim();
    double? monto = double.tryParse(montoStr);

    if (monto == null || monto <= 0) {
      setState(() {
        _mensajeError = 'Error: El monto debe ser mayor que cero';
        _valorPropina = 0.0;
        _totalPagar = 0.0;
      });
      return;
    }

    setState(() {
      _mensajeError = '';
      _valorPropina = monto * (_porcentajePropina / 100);
      _totalPagar = monto + _valorPropina;
    });
  }

  void _reiniciarCalculadora() {
    _montoController.clear();
    setState(() {
      _porcentajePropina = 10.0;
      _valorPropina = 0.0;
      _totalPagar = 0.0;
      _mensajeError = '';
    });
  }

  @override
  void dispose() {
    _montoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Propinas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _montoController,
              decoration: const InputDecoration(
                labelText: 'Monto de la cuenta',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 20),
            const Text(
              'Selecciona el porcentaje de propina:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Column(
              children: [
                RadioListTile<double>(
                  title: const Text('5%'),
                  value: 5.0,
                  groupValue: _porcentajePropina,
                  onChanged: (value) {
                    setState(() {
                      _porcentajePropina = value!;
                      _calcularPropina();
                    });
                  },
                ),
                RadioListTile<double>(
                  title: const Text('10%'),
                  value: 10.0,
                  groupValue: _porcentajePropina,
                  onChanged: (value) {
                    setState(() {
                      _porcentajePropina = value!;
                      _calcularPropina();
                    });
                  },
                ),
                RadioListTile<double>(
                  title: const Text('15%'),
                  value: 15.0,
                  groupValue: _porcentajePropina,
                  onChanged: (value) {
                    setState(() {
                      _porcentajePropina = value!;
                      _calcularPropina();
                    });
                  },
                ),
                RadioListTile<double>(
                  title: const Text('20%'),
                  value: 20.0,
                  groupValue: _porcentajePropina,
                  onChanged: (value) {
                    setState(() {
                      _porcentajePropina = value!;
                      _calcularPropina();
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _calcularPropina,
              icon: const Icon(Icons.calculate),
              label: const Text('Calcular'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
            const SizedBox(height: 20),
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
            if (_valorPropina > 0) ...[
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'Monto de la cuenta: RD\$${_montoController.text}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Propina: $_porcentajePropina%',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const Divider(height: 20),
                      Text(
                        'Valor de la propina: RD\$${_valorPropina.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Total a pagar: RD\$${_totalPagar.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _reiniciarCalculadora,
              icon: const Icon(Icons.refresh),
              label: const Text('Reiniciar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
