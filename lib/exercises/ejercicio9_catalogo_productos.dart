import 'package:flutter/material.dart';

class Producto {
  final String nombre;
  final double precio;
  final String descripcion;
  final String imagen;
  final String categoria;

  const Producto({
    required this.nombre,
    required this.precio,
    required this.descripcion,
    required this.imagen,
    required this.categoria,
  });
}

class Ejercicio9CatalogoProductos extends StatelessWidget {
  const Ejercicio9CatalogoProductos({super.key});

  static const List<Producto> _productos = [
    Producto(
      nombre: 'Computadora Portátil',
      precio: 25000.00,
      descripcion: 'Laptop de alto rendimiento con procesador Intel Core i7, 16GB RAM y SSD de 512GB. Ideal para trabajo y gaming.',
      imagen: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400',
      categoria: 'Electrónica',
    ),
    Producto(
      nombre: 'Teléfono Móvil',
      precio: 18000.00,
      descripcion: 'Smartphone con pantalla AMOLED de 6.5 pulgadas, cámara de 108MP y batería de 5000mAh.',
      imagen: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
      categoria: 'Electrónica',
    ),
    Producto(
      nombre: 'Audífonos',
      precio: 3500.00,
      descripcion: 'Audífonos inalámbricos con cancelación de ruido y 30 horas de batería.',
      imagen: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
      categoria: 'Audio',
    ),
    Producto(
      nombre: 'Teclado Mecánico',
      precio: 4500.00,
      descripcion: 'Teclado gaming RGB con switches mecánicos azules y retroiluminación personalizable.',
      imagen: 'https://images.unsplash.com/photo-1587829741301-dc798b91add1?w=400',
      categoria: 'Accesorios',
    ),
    Producto(
      nombre: 'Reloj Inteligente',
      precio: 6000.00,
      descripcion: 'Smartwatch con monitor de ritmo cardíaco, GPS integrado y resistencia al agua.',
      imagen: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
      categoria: 'Wearables',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: _productos.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetalleProducto(producto: _productos[index]),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Image.network(
                      _productos[index].imagen,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.image_not_supported, size: 50),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _productos[index].nombre,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'RD\$${_productos[index].precio.toStringAsFixed(2)}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _productos[index].categoria,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetalleProducto extends StatelessWidget {
  final Producto producto;

  const DetalleProducto({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Producto'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              producto.imagen,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 300,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.image_not_supported, size: 100),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    producto.nombre,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      producto.categoria,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'RD\$${producto.precio.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Descripción',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    producto.descripcion,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Regresar al catálogo'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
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
