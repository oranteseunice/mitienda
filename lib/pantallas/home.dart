import 'package:flutter/material.dart';
import 'create.dart';
import 'read.dart';
import 'delete.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Tienda'),
      ),

      body: Column(
        children: [

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const Create(),
                ),
              );
            },
            child: const Text('CREATE'),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const Read(),
                ),
              );
            },
            child: const Text('READ'),
          ),

          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'UPDATE se realiza dentro de READ',
                  ),
                ),
              );
            },
            child: const Text('UPDATE'),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const Delete(),
                ),
              );
            },
            child: const Text('DELETE'),
          ),
        ],
      ),
    );
  }
}