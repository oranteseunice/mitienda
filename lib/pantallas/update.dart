import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Update extends StatefulWidget {
  final int id;
  final String titulo;
  final String categoria;
  final String precio;

  const Update({
    super.key,
    required this.id,
    required this.titulo,
    required this.categoria,
    required this.precio,
  });

  @override
  State<Update> createState() => _UpdateState();
}

class _UpdateState extends State<Update> {
  late TextEditingController titulo;
  late TextEditingController categoria;
  late TextEditingController precio;

  final supabase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();

    titulo = TextEditingController(text: widget.titulo);
    categoria = TextEditingController(text: widget.categoria);
    precio = TextEditingController(text: widget.precio);
  }

  void actualizarProducto() {
    supabase.from('productos').update({
      'nombre_producto': titulo.text,
      'categoria': categoria.text,
      'precio': precio.text,
    }).eq('id', widget.id).then((value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Producto actualizado')),
      );

      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),

      appBar: AppBar(
        title: const Text('Editar Producto'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: titulo,
              decoration: InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: categoria,
              decoration: InputDecoration(
                labelText: 'Categoría',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: precio,
              decoration: InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: actualizarProducto,
                child: const Text('Actualizar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}