import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Read extends StatefulWidget {
  const Read({super.key});

  @override
  State<Read> createState() => _ReadState();
}

class _ReadState extends State<Read> {
  final supabase = Supabase.instance.client;

  List productos = [];

  @override
  void initState() {
    super.initState();
    cargarProductos();
  }

  void cargarProductos() {
    supabase.from('productos').select().then((data) {
      print(data);

      setState(() {
        productos = data;
      });
    }).catchError((error) {
      print(error);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('READ'),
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
                      item['nombre_producto'].toString(),
                    ),
                    subtitle: Text(
                      'Categoría: ${item['categoria']}  Precio: \$${item['precio']}',
                    ),
                  ),
                );
              },
            ),
    );
  }
}