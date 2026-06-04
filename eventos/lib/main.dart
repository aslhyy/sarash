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
        title: const Text("Eventos Académicos"),
        backgroundColor:  Color.fromARGB(255, 75, 100, 104),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Icon(
              Icons.event,
              size: 100,
              color: Colors.indigo,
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
                  Icons.list,
                  color: Color.fromARGB(255, 75, 100, 104),
                ),
                title: const Text("Lista de Eventos"),
                subtitle: const Text("Consultar eventos"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const EventosScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.app_registration,
                  color: Color.fromARGB(255, 75, 100, 104),
                ),
                title: const Text("Inscripción"),
                subtitle: const Text("Registrarse a un evento"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const InscripcionScreen(),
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

class EventosScreen extends StatelessWidget {
  const EventosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> eventos = [
      {
        "nombre": "Seminario Flutter",
        "fecha": "15/06/2026",
        "lugar": "Auditorio Principal",
        "duracion": "4 Horas",
        "tipo": "Tecnología",
      },
      {
        "nombre": "Congreso ADSO",
        "fecha": "20/06/2026",
        "lugar": "Centro de Eventos",
        "duracion": "8 Horas",
        "tipo": "Académico",
      },
      {
        "nombre": "Taller de Bases de Datos",
        "fecha": "25/06/2026",
        "lugar": "Sala 3",
        "duracion": "3 Horas",
        "tipo": "Capacitación",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Eventos"),
        backgroundColor:  Color.fromARGB(255, 75, 100, 104),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: eventos.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.event_available,
                color: Color.fromARGB(255, 75, 100, 104),
              ),
              title: Text(eventos[index]["nombre"]!),
              subtitle: Text(
                "Fecha: ${eventos[index]["fecha"]}\n"
                "Lugar: ${eventos[index]["lugar"]}",
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetalleEventoScreen(
                      evento: eventos[index],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetalleEventoScreen extends StatelessWidget {
  final Map<String, String> evento;

  const DetalleEventoScreen({
    super.key,
    required this.evento,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del Evento"),
        backgroundColor:  Color.fromARGB(255, 75, 100, 104),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Icon(
              Icons.event_note,
              size: 100,
              color:  Color.fromARGB(255, 75, 100, 104),
            ),

            const SizedBox(height: 20),

            Text(
              evento["nombre"]!,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            Text(
              "Fecha: ${evento["fecha"]}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Lugar: ${evento["lugar"]}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Duración: ${evento["duracion"]}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Tipo: ${evento["tipo"]}",
              style: const TextStyle(fontSize: 18),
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

class InscripcionScreen extends StatefulWidget {
  const InscripcionScreen({super.key});

  @override
  State<InscripcionScreen> createState() =>
      _InscripcionScreenState();
}

class _InscripcionScreenState
    extends State<InscripcionScreen> {
  final GlobalKey<FormState> formKey =
      GlobalKey<FormState>();

  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController correoController =
      TextEditingController();

  final TextEditingController documentoController =
      TextEditingController();

  final TextEditingController programaController =
      TextEditingController();

  String resultado = '';

  bool validarCorreo(String correo) {
    return correo.contains('@') &&
        correo.contains('.');
  }

  void registrar() {
    if (formKey.currentState!.validate()) {
      setState(() {
        resultado =
            "Inscripción realizada para ${nombreController.text}";
      });
    }
  }

  void limpiar() {
    setState(() {
      nombreController.clear();
      correoController.clear();
      documentoController.clear();
      programaController.clear();
      resultado = '';
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    correoController.dispose();
    documentoController.dispose();
    programaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Formulario de Inscripción"),
        backgroundColor:  Color.fromARGB(255, 75, 100, 104),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const Icon(
                Icons.app_registration,
                size: 90,
                color:  Color.fromARGB(255, 75, 100, 104),
              ),

              const SizedBox(height: 20),

              const Text(
                "Inscripción a Evento",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: "Nombre",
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
                controller: correoController,
                decoration: const InputDecoration(
                  labelText: "Correo",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Correo obligatorio";
                  }

                  if (!validarCorreo(value)) {
                    return "Correo no válido";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: documentoController,
                decoration: const InputDecoration(
                  labelText: "Documento",
                  prefixIcon: Icon(Icons.badge),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Documento obligatorio";
                  }

                  if (value.length < 6) {
                    return "Mínimo 6 caracteres";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: programaController,
                decoration: const InputDecoration(
                  labelText:
                      "Programa de Formación",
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
                      registrar();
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
                    color:  Color.fromARGB(255, 75, 100, 104),
                    borderRadius:
                        BorderRadius.circular(10),
                    border: Border.all(
                      color:  Color.fromARGB(255, 75, 100, 104),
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