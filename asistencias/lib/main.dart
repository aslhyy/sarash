import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const InicioScreen(),
    );
  }
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pantalla),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Control de Asistencia"),
        backgroundColor: const Color.fromARGB(255, 59, 64, 90),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Icon(
              Icons.fact_check,
              size: 100,
              color: Color.fromARGB(255, 81, 87, 124),
            ),

            const SizedBox(height: 20),

            const Text(
              "Menú Principal",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Seleccione una opción",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.people,
                  color: Color.fromARGB(255, 2, 2, 2),
                ),
                title: const Text("Listado de Aprendices"),
                subtitle: const Text("Consultar asistencia"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const AprendicesScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.edit_note,
                  color: Color.fromARGB(255, 255, 1, 1),
                ),
                title: const Text("Reportar Novedad"),
                subtitle: const Text("Registrar una novedad"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const NovedadScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.bar_chart,
                  color: Colors.orange,
                ),
                title: const Text("Resumen Visual"),
                subtitle: const Text("Ver estadísticas"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const ResumenScreen(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AprendicesScreen extends StatelessWidget {
  const AprendicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> aprendices = [
      {
        "nombre": "Sarah Castro",
        "ficha": "3203082",
        "estado": "No asistió",
      },
      {
        "nombre": "Camila Castro",
        "ficha": "3203082",
        "estado": "Llegó tarde",
      },
      {
        "nombre": "Aslhy Casteblanco",
        "ficha": "3203082",
        "estado": "No asistió",
      },
      {
        "nombre": "Pilar Rodriguez",
        "ficha": "3203082",
        "estado": "Asistió",
      },
      {
        "nombre": "Mailo Casteblanco",
        "ficha": "3203082",
        "estado": "Llegó tarde",
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Listado de Aprendices"),
        backgroundColor: Color.fromARGB(255, 59, 64, 90),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: aprendices.length,
              itemBuilder: (context, index) {
                Color colorEstado = Colors.green;
                IconData iconoEstado = Icons.check_circle;

                if (aprendices[index]["estado"] ==
                    "Llegó tarde") {
                  colorEstado = Colors.orange;
                  iconoEstado = Icons.access_time;
                }

                if (aprendices[index]["estado"] ==
                    "No asistió") {
                  colorEstado = Colors.red;
                  iconoEstado = Icons.cancel;
                }

                return Card(
                  child: ListTile(
                    leading: Icon(
                      iconoEstado,
                      color: colorEstado,
                    ),
                    title: Text(
                      aprendices[index]["nombre"],
                    ),
                    subtitle: Text(
                      "Ficha: ${aprendices[index]["ficha"]}\nEstado: ${aprendices[index]["estado"]}",
                    ),
                  ),
                );
              },
            ),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Regresar"),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class NovedadScreen extends StatefulWidget {
  const NovedadScreen({super.key});

  @override
  State<NovedadScreen> createState() =>
      _NovedadScreenState();
}

class _NovedadScreenState extends State<NovedadScreen> {
  final GlobalKey<FormState> formKey =
      GlobalKey<FormState>();

  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController fechaController =
      TextEditingController();

  final TextEditingController motivoController =
      TextEditingController();

  final TextEditingController instructorController =
      TextEditingController();

  String resultado = '';

  void registrarNovedad() {
    if (formKey.currentState!.validate()) {
      setState(() {
        resultado =
            "Novedad registrada para ${nombreController.text}";
      });
    }
  }

  void limpiar() {
    setState(() {
      nombreController.clear();
      fechaController.clear();
      motivoController.clear();
      instructorController.clear();
      resultado = '';
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    fechaController.dispose();
    motivoController.dispose();
    instructorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reportar Novedad"),
        backgroundColor: Color.fromARGB(255, 59, 64, 90),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const Icon(
                Icons.assignment,
                size: 90,
                color: Color.fromARGB(255, 59, 64, 90),
              ),

              const SizedBox(height: 20),

              const Text(
                "Formulario de Novedad",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: "Nombre del aprendiz",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Nombre obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: fechaController,
                decoration: const InputDecoration(
                  labelText: "Fecha",
                  prefixIcon:
                      Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "La fecha es obligatoria";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: motivoController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Motivo",
                  prefixIcon: Icon(Icons.note),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Motivo obligatorio";
                  }

                  if (value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: instructorController,
                decoration: const InputDecoration(
                  labelText:
                      "Instructor que reporta",
                  prefixIcon: Icon(Icons.school),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      registrarNovedad();
                    },
                    child: const Text("Registrar"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      limpiar();
                    },
                    child: const Text("Limpiar"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              if (resultado.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    borderRadius:
                        BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.green,
                    ),
                  ),
                  child: Text(
                    resultado,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Regresar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResumenScreen extends StatelessWidget {
  const ResumenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resumen Visual"),
        backgroundColor: Color.fromARGB(255, 59, 64, 90),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Icon(
              Icons.bar_chart,
              size: 100,
              color: Color.fromARGB(255, 75, 117, 128),
            ),

            const SizedBox(height: 20),

            const Text(
              "Resumen de Asistencia",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              color: Colors.green.shade100,
              child: const ListTile(
                leading: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
                title: Text("Asistieron"),
                trailing: Text(
                  "18",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),

            Card(
              color: Colors.orange.shade100,
              child: const ListTile(
                leading: Icon(
                  Icons.access_time,
                  color: Colors.orange,
                ),
                title: Text("Llegaron tarde"),
                trailing: Text(
                  "4",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),

            Card(
              color: Colors.red.shade100,
              child: const ListTile(
                leading: Icon(
                  Icons.cancel,
                  color: Colors.red,
                ),
                title: Text("No asistieron"),
                trailing: Text(
                  "2",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Regresar"),
            ),
          ],
        ),
      ),
    );
  }
}