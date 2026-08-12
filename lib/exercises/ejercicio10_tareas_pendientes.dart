import 'package:flutter/material.dart';

enum Prioridad { baja, media, alta }

class Tarea {
  String titulo;
  String descripcion;
  DateTime fechaLimite;
  Prioridad prioridad;
  bool completada;

  Tarea({
    required this.titulo,
    required this.descripcion,
    required this.fechaLimite,
    required this.prioridad,
    this.completada = false,
  });
}

class Ejercicio10TareasPendientes extends StatefulWidget {
  const Ejercicio10TareasPendientes({super.key});

  @override
  State<Ejercicio10TareasPendientes> createState() => _Ejercicio10TareasPendientesState();
}

class _Ejercicio10TareasPendientesState extends State<Ejercicio10TareasPendientes> {
  final List<Tarea> _tareas = [];
  Tarea? _tareaEditando;

  void _agregarOTarea(Tarea tarea) {
    setState(() {
      if (_tareaEditando != null) {
        int index = _tareas.indexOf(_tareaEditando!);
        _tareas[index] = tarea;
        _tareaEditando = null;
      } else {
        _tareas.add(tarea);
      }
    });
  }

  void _editarTarea(Tarea tarea) {
    setState(() {
      _tareaEditando = tarea;
    });
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormularioTarea(
          tarea: tarea,
          onGuardar: _agregarOTarea,
        ),
      ),
    );
  }

  void _eliminarTarea(Tarea tarea) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar eliminación'),
          content: Text('¿Estás seguro de que deseas eliminar la tarea "${tarea.titulo}"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _tareas.remove(tarea);
                });
                Navigator.of(context).pop();
              },
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );
  }

  void _toggleCompletada(Tarea tarea) {
    setState(() {
      tarea.completada = !tarea.completada;
    });
  }

  int get _totalTareas => _tareas.length;
  int get _tareasPendientes => _tareas.where((t) => !t.completada).length;
  int get _tareasCompletadas => _tareas.where((t) => t.completada).length;

  Color _getColorPrioridad(Prioridad prioridad) {
    switch (prioridad) {
      case Prioridad.baja:
        return Colors.green;
      case Prioridad.media:
        return Colors.orange;
      case Prioridad.alta:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tareas Pendientes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard('Total', _totalTareas, Colors.blue),
                _buildStatCard('Pendientes', _tareasPendientes, Colors.orange),
                _buildStatCard('Completadas', _tareasCompletadas, Colors.green),
              ],
            ),
          ),
          Expanded(
            child: _tareas.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.task_alt, size: 80, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No hay tareas',
                          style: TextStyle(fontSize: 20, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _tareas.length,
                    itemBuilder: (context, index) {
                      final tarea = _tareas[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: Checkbox(
                            value: tarea.completada,
                            onChanged: (_) => _toggleCompletada(tarea),
                          ),
                          title: Text(
                            tarea.titulo,
                            style: TextStyle(
                              decoration: tarea.completada
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: tarea.completada ? Colors.grey : null,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tarea.descripcion,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: tarea.completada ? Colors.grey : null,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today,
                                    size: 14,
                                    color: Colors.grey[600],
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${tarea.fechaLimite.day}/${tarea.fechaLimite.month}/${tarea.fechaLimite.year}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _getColorPrioridad(tarea.prioridad),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      tarea.prioridad.name.toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _editarTarea(tarea),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _eliminarTarea(tarea),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _tareaEditando = null;
          });
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FormularioTarea(
                onGuardar: _agregarOTarea,
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatCard(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}

class FormularioTarea extends StatefulWidget {
  final Tarea? tarea;
  final Function(Tarea) onGuardar;

  const FormularioTarea({super.key, this.tarea, required this.onGuardar});

  @override
  State<FormularioTarea> createState() => _FormularioTareaState();
}

class _FormularioTareaState extends State<FormularioTarea> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _tituloController;
  late TextEditingController _descripcionController;
  DateTime? _fechaLimite;
  Prioridad _prioridad = Prioridad.media;

  @override
  void initState() {
    super.initState();
    _tituloController = TextEditingController(text: widget.tarea?.titulo ?? '');
    _descripcionController = TextEditingController(text: widget.tarea?.descripcion ?? '');
    _fechaLimite = widget.tarea?.fechaLimite;
    _prioridad = widget.tarea?.prioridad ?? Prioridad.media;
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  Future<void> _seleccionarFecha() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fechaLimite ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _fechaLimite = picked;
      });
    }
  }

  void _guardarTarea() {
    if (_formKey.currentState!.validate() && _fechaLimite != null) {
      final tarea = Tarea(
        titulo: _tituloController.text,
        descripcion: _descripcionController.text,
        fechaLimite: _fechaLimite!,
        prioridad: _prioridad,
        completada: widget.tarea?.completada ?? false,
      );
      widget.onGuardar(tarea);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tarea == null ? 'Nueva Tarea' : 'Editar Tarea'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El título es obligatorio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: _seleccionarFecha,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Fecha límite *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Text(
                    _fechaLimite == null
                        ? 'Seleccionar fecha'
                        : '${_fechaLimite!.day}/${_fechaLimite!.month}/${_fechaLimite!.year}',
                    style: TextStyle(
                      color: _fechaLimite == null ? Colors.grey : null,
                    ),
                  ),
                ),
              ),
              if (_fechaLimite == null)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 8),
                  child: Text(
                    'La fecha límite es obligatoria',
                    style: TextStyle(color: Colors.red[700], fontSize: 12),
                  ),
                ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Prioridad>(
                value: _prioridad,
                decoration: const InputDecoration(
                  labelText: 'Prioridad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.priority_high),
                ),
                items: const [
                  DropdownMenuItem(value: Prioridad.baja, child: Text('Baja')),
                  DropdownMenuItem(value: Prioridad.media, child: Text('Media')),
                  DropdownMenuItem(value: Prioridad.alta, child: Text('Alta')),
                ],
                onChanged: (Prioridad? value) {
                  setState(() {
                    _prioridad = value!;
                  });
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _guardarTarea,
                  icon: const Icon(Icons.save),
                  label: const Text('Guardar'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
