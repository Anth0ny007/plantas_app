import 'package:mis_plantas_app/models/planta.dart';
import 'package:flutter/material.dart';

class PlantaCard extends StatelessWidget {
  final Planta planta;
  final VoidCallback onDelete;

  const PlantaCard({
    super.key,
    required this.planta,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),

        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.green.shade700,
          child: const Icon(
            Icons.eco,
            color: Colors.white,
          ),
        ),

        title: Text(
          planta.nombre,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        // subtitle: Text(
        //   "ID: ${planta.id}",
        //   style: TextStyle(
        //     color: Colors.grey.shade700,
        //   ),
        // ),

        trailing: IconButton(
          onPressed: onDelete,
          icon: const Icon(
            Icons.delete,
            color: Colors.red,
            size: 30,
          ),
        ),
      ),
    );
  }
}