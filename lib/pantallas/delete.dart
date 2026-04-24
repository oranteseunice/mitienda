import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Delete extends StatefulWidget {
  const Delete({super.key});

  @override
  State<Delete> createState() => _DeleteState();
}

class _DeleteState extends State<Delete> {
  final supabase = Supabase.instance.client;

  List productos = [];

  @override
  void initState() {
    super.initState();
    cargarProductos();
  }

  void cargarProductos() {
    supabase.from('productos').select().then((data) {
      setState(() {
        productos = data;
      });
    });
  }

  void confirmarEliminar(int id) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar Producto'),
          content: const Text(
            '¿deseas eliminar este producto?',
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('cancelar'),
            ),

            TextButton(
              onPressed: () {
                eliminarProducto(id);
                Navigator.pop(context);
              },
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );
  }

  void eliminarProducto(int id) {
    supabase
        .from('productos')
        .delete()
        .eq('id', id)
        .then((value) {
      cargarProductos();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Producto eliminado'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DELETE'),
      ),

      body: productos.isEmpty
          ? const Center(
              child: Text('No hay productos'),
            )
          : ListView.builder(
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final item = productos[index];

                return Card(
                  child: ListTile(
                    title: Text(
                      item['nombre_producto'],
                    ),
                    subtitle: Text(
                      '${item['categoria']} - \$${item['precio']}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        confirmarEliminar(
                          item['id'],
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}