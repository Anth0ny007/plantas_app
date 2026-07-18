import 'package:flutter/material.dart';

import 'package:mis_plantas_app/database/database_planta.dart';
import 'package:mis_plantas_app/models/planta.dart';
import 'package:mis_plantas_app/widgets/planta_card.dart';

class PlantaPage extends StatefulWidget {
  const PlantaPage({super.key});

  @override
  State<PlantaPage> createState() => _PlantaPageState();
}

class _PlantaPageState extends State<PlantaPage> {

  final TextEditingController controller = TextEditingController();

  List<Planta> plantas = [];

  @override
  void initState() {
    super.initState();
    cargarPlantas();
  }

  Future<void> cargarPlantas() async {
    plantas = await DatabaseHelper.instance.obtenerPlantas();
    setState(() {});
  }

  Future<void> agregarPlanta() async {
    final messenger = ScaffoldMessenger.of(context);

    String nombre = controller.text.trim();

    if (nombre.isEmpty) return;

    await DatabaseHelper.instance.insertarPlanta(
      Planta(nombre: nombre),
    );

    if (!mounted) return;

    controller.clear();

    await cargarPlantas();

    messenger.showSnackBar(
      const SnackBar(
        content: Text("Planta agregada correctamente"),
      ),
    );
  }

  Future<void> eliminarPlanta(int id) async {
    final messenger = ScaffoldMessenger.of(context);

    await DatabaseHelper.instance.eliminarPlanta(id);

    if (!mounted) return;

    await cargarPlantas();

    messenger.showSnackBar(
      const SnackBar(
        content: Text("Planta eliminada"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌿 Especies de Plantas"),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xffd8f3dc),
              Color(0xffb7e4c7),
              Color(0xff95d5b2),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: controller,

                        decoration: InputDecoration(
                          labelText: "Nombre de la especie",
                          prefixIcon: const Icon(Icons.eco),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: agregarPlanta,
                          icon: const Icon(Icons.add),
                          label: const Text("Agregar"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              vertical: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: plantas.isEmpty? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              Icons.local_florist,
                              size: 90,
                              color: Colors.green,
                            ),

                            SizedBox(height: 15),

                            Text(
                              "No hay plantas registradas",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ): ListView.builder(
                        itemCount: plantas.length,
                        itemBuilder: (context, index) {
                          return PlantaCard(
                            planta: plantas[index],
                            onDelete: () {
                              mostrarDialogoEliminar(
                                plantas[index],
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void mostrarDialogoEliminar(Planta planta) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Eliminar"),
          content: Text(
            "¿Desea eliminar '${planta.nombre}'?",
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),

            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await eliminarPlanta(planta.id!);
              },
              child: const Text("Eliminar"),
            )
          ],
        );
      },
    );
  }
}