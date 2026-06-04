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
      title: 'Seguimiento de Proyectos',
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
        title: const Text(
          "Seguimiento de Proyectos",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 41, 128, 185),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 15),

            const Icon(
              Icons.dashboard,
              size: 95,
              color: Color.fromARGB(255, 41, 128, 185),
            ),

            const SizedBox(height: 15),

            const Text(
              "Dashboard de Proyectos",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Consulta el estado y avance de los proyectos formativos.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.folder,
                  color: Color.fromARGB(255, 41, 128, 185),
                ),
                title: const Text("Proyectos"),
                subtitle: const Text("Ver proyectos registrados"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const ProyectosScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.assignment,
                  color: Color.fromARGB(255, 46, 204, 113),
                ),
                title: const Text("Reporte de Avance"),
                subtitle: const Text("Registrar novedades"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const ReporteAvanceScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.tips_and_updates,
                  color: Color.fromARGB(255, 243, 156, 18),
                ),
                title: const Text("Recomendaciones"),
                subtitle: const Text("Buenas prácticas"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const RecomendacionesScreen(),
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

class ProyectosScreen extends StatelessWidget {
  const ProyectosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List proyectos = [
      {
        "nombre": "Sistema Biblioteca",
        "equipo": "Equipo ADSO 1",
        "avance": "70%",
        "estado": "En proceso",
        "entrega": "15/06/2026",
      },
      {
        "nombre": "App Inventario",
        "equipo": "Equipo ADSO 2",
        "avance": "45%",
        "estado": "Desarrollo",
        "entrega": "25/06/2026",
      },
      {
        "nombre": "Portal Web Empresarial",
        "equipo": "Equipo ADSO 3",
        "avance": "90%",
        "estado": "Pruebas",
        "entrega": "10/06/2026",
      },
      {
        "nombre": "Sistema de Ventas",
        "equipo": "Equipo ADSO 4",
        "avance": "60%",
        "estado": "Implementación",
        "entrega": "30/06/2026",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Lista de Proyectos",
          style: TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 41, 128, 185),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: proyectos.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor:
                      Color.fromARGB(255, 41, 128, 185),
                  child: Icon(
                    Icons.folder,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  proyectos[index]["nombre"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "Equipo: ${proyectos[index]["equipo"]}\n"
                  "Avance: ${proyectos[index]["avance"]}\n"
                  "Estado: ${proyectos[index]["estado"]}\n"
                  "Entrega: ${proyectos[index]["entrega"]}",
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ReporteAvanceScreen extends StatefulWidget {
  const ReporteAvanceScreen({super.key});

  @override
  State<ReporteAvanceScreen> createState() =>
      _ReporteAvanceScreenState();
}

class _ReporteAvanceScreenState
    extends State<ReporteAvanceScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Reporte de Avance",
          style: TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 46, 204, 113),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Icon(
                Icons.assignment,
                size: 90,
                color: Color.fromARGB(255, 46, 204, 113),
              ),

              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nombre del proyecto",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Avance actual",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Debe escribir el avance";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Dificultad encontrada",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Acción de mejora",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(220, 55),
                  backgroundColor:
                      const Color.fromARGB(255, 46, 204, 113),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Reporte registrado correctamente",
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Guardar Reporte",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class RecomendacionesScreen extends StatelessWidget {
  const RecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Recomendaciones",
          style: TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 243, 156, 18),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Icon(
              Icons.tips_and_updates,
              size: 90,
              color: Color.fromARGB(255, 243, 156, 18),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
                title: Text(
                  "Actualizar el avance semanalmente.",
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
                title: Text(
                  "Registrar las dificultades encontradas.",
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
                title: Text(
                  "Mantener comunicación constante.",
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
                title: Text(
                  "Cumplir el cronograma de entregas.",
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color.fromARGB(255, 243, 156, 18),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Volver al menú"),
            ),
          ],
        ),
      ),
    );
  }
}