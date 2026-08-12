import 'package:flutter/material.dart';

class Ejercicio7RegistroEstudiante extends StatefulWidget {
  const Ejercicio7RegistroEstudiante({super.key});

  @override
  State<Ejercicio7RegistroEstudiante> createState() => _Ejercicio7RegistroEstudianteState();
}

class _Ejercicio7RegistroEstudianteState extends State<Ejercicio7RegistroEstudiante> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _matriculaController = TextEditingController();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  String? _carrera;
  String? _sexo;
  bool _terminosAceptados = false;

  final List<String> _carreras = [
    'Ingeniería de Sistemas',
    'Ingeniería Civil',
    'Medicina',
    'Derecho',
    'Arquitectura',
    'Psicología',
    'Administración de Empresas',
  ];

  void _registrarEstudiante() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Registro Exitoso'),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Matrícula: ${_matriculaController.text}'),
                  const SizedBox(height: 8),
                  Text('Nombre: ${_nombreController.text}'),
                  const SizedBox(height: 8),
                  Text('Correo: ${_correoController.text}'),
                  const SizedBox(height: 8),
                  Text('Carrera: $_carrera'),
                  const SizedBox(height: 8),
                  Text('Edad: ${_edadController.text}'),
                  const SizedBox(height: 8),
                  Text('Sexo: $_sexo'),
                  const SizedBox(height: 8),
                  Text('Términos aceptados: Sí'),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Cerrar'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _limpiarFormulario();
                },
                child: const Text('Limpiar formulario'),
              ),
            ],
          );
        },
      );
    }
  }

  void _limpiarFormulario() {
    _matriculaController.clear();
    _nombreController.clear();
    _correoController.clear();
    _edadController.clear();
    setState(() {
      _carrera = null;
      _sexo = null;
      _terminosAceptados = false;
    });
  }

  @override
  void dispose() {
    _matriculaController.dispose();
    _nombreController.dispose();
    _correoController.dispose();
    _edadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Estudiante'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _matriculaController,
                decoration: const InputDecoration(
                  labelText: 'Matrícula',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La matrícula es obligatoria';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _correoController,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El correo es obligatorio';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'El correo debe contener @ y un punto';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _carrera,
                decoration: const InputDecoration(
                  labelText: 'Carrera',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                items: _carreras.map((String carrera) {
                  return DropdownMenuItem<String>(
                    value: carrera,
                    child: Text(carrera),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _carrera = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Debe seleccionar una carrera';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _edadController,
                decoration: const InputDecoration(
                  labelText: 'Edad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.cake),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La edad es obligatoria';
                  }
                  int? edad = int.tryParse(value);
                  if (edad == null || edad <= 0) {
                    return 'La edad debe ser un número mayor que cero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Text('Sexo:', style: TextStyle(fontSize: 16)),
              Column(
                children: [
                  RadioListTile<String>(
                    title: const Text('Masculino'),
                    value: 'Masculino',
                    groupValue: _sexo,
                    onChanged: (String? value) {
                      setState(() {
                        _sexo = value;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Femenino'),
                    value: 'Femenino',
                    groupValue: _sexo,
                    onChanged: (String? value) {
                      setState(() {
                        _sexo = value;
                      });
                    },
                  ),
                ],
              ),
              if (_sexo == null)
                Padding(
                  padding: const EdgeInsets.only(left: 12, bottom: 8),
                  child: Text(
                    'Debe seleccionar el sexo',
                    style: TextStyle(color: Colors.red[700], fontSize: 12),
                  ),
                ),
              CheckboxListTile(
                title: const Text('Acepto los términos y condiciones'),
                value: _terminosAceptados,
                onChanged: (bool? value) {
                  setState(() {
                    _terminosAceptados = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              if (!_terminosAceptados)
                Padding(
                  padding: const EdgeInsets.only(left: 12, bottom: 8),
                  child: Text(
                    'Debe aceptar los términos y condiciones',
                    style: TextStyle(color: Colors.red[700], fontSize: 12),
                  ),
                ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  if (_sexo != null && _terminosAceptados) {
                    _registrarEstudiante();
                  }
                },
                icon: const Icon(Icons.check),
                label: const Text('Registrar'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _limpiarFormulario,
                icon: const Icon(Icons.clear),
                label: const Text('Limpiar formulario'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
