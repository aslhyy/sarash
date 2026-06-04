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
      title: 'Inventario de Herramientas',
      theme: ThemeData(),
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
          "Inventario de Herramientas",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 52, 73, 94),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 10),

            const Icon(
              Icons.handyman,
              size: 90,
              color: Color.fromARGB(255, 52, 73, 94),
            ),

            const SizedBox(height: 15),

            const Text(
              "Control de herramientas",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Administra el inventario del ambiente de formación",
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
                  Icons.build,
                  color: Color.fromARGB(255, 52, 73, 94),
                ),
                title: const Text("Herramientas"),
                subtitle: const Text("Consultar inventario"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const HerramientasScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.assignment,
                  color: Color.fromARGB(255, 76, 175, 80),
                ),
                title: const Text("Reportar herramienta"),
                subtitle: const Text("Registrar novedad"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const ReporteScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.tips_and_updates,
                  color: Color.fromARGB(255, 255, 152, 0),
                ),
                title: const Text("Recomendaciones"),
                subtitle: const Text("Cuidado de herramientas"),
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

class HerramientasScreen extends StatelessWidget {
  const HerramientasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List herramientas = [
      {
        "nombre": "Martillo",
        "cantidad": "12",
        "estado": "Bueno",
        "ubicacion": "Estante A",
        "icono": Icons.handyman,
      },
      {
        "nombre": "Taladro",
        "cantidad": "4",
        "estado": "Regular",
        "ubicacion": "Almacén",
        "icono": Icons.build,
      },
      {
        "nombre": "Destornillador",
        "cantidad": "15",
        "estado": "Bueno",
        "ubicacion": "Mesa 2",
        "icono": Icons.construction,
      },
      {
        "nombre": "Llave inglesa",
        "cantidad": "8",
        "estado": "Excelente",
        "ubicacion": "Estante B",
        "icono": Icons.settings,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Herramientas",
          style: TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 52, 73, 94),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: herramientas.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      const Color.fromARGB(255, 52, 73, 94),
                  child: Icon(
                    herramientas[index]["icono"] as IconData,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  herramientas[index]["nombre"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "Cantidad: ${herramientas[index]["cantidad"]}\n"
                  "Estado: ${herramientas[index]["estado"]}\n"
                  "Ubicación: ${herramientas[index]["ubicacion"]}",
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ReporteScreen extends StatefulWidget {
  const ReporteScreen({super.key});

  @override
  State<ReporteScreen> createState() => _ReporteScreenState();
}

class _ReporteScreenState extends State<ReporteScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Reporte",
          style: TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 76, 175, 80),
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
                color: Color.fromARGB(255, 76, 175, 80),
              ),

              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nombre de la herramienta",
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
                  labelText: "Cantidad",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Ingrese una cantidad";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Estado",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Observación",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 10) {
                    return "Debe tener mínimo 10 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 55),
                  backgroundColor:
                      const Color.fromARGB(255, 76, 175, 80),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Reporte enviado correctamente",
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Enviar reporte",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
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
        backgroundColor: const Color.fromARGB(255, 255, 152, 0),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Icon(
              Icons.tips_and_updates,
              size: 90,
              color: Color.fromARGB(255, 255, 152, 0),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text(
                    "Mantener las herramientas limpias."),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text(
                    "Guardar cada herramienta en su ubicación."),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text(
                    "Reportar daños inmediatamente."),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text(
                    "Realizar mantenimiento preventivo."),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color.fromARGB(255, 255, 152, 0),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Volver al menú"),
            )
          ],
        ),
      ),
    );
  }
}