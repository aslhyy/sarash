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
      title: 'Hábitos Saludables',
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
          "Hábitos Saludables",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 67, 160, 71),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 15),

            const Icon(
              Icons.favorite,
              size: 95,
              color: Color.fromARGB(255, 67, 160, 71),
            ),

            const SizedBox(height: 15),

            const Text(
              "Vive Saludablemente",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Pequeños hábitos diarios pueden transformar tu vida.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.list_alt,
                  color: Color.fromARGB(255, 67, 160, 71),
                ),
                title: const Text("Hábitos"),
                subtitle: const Text("Consultar hábitos saludables"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const HabitosScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.assignment,
                  color: Color.fromARGB(255, 33, 150, 243),
                ),
                title: const Text("Compromiso Personal"),
                subtitle: const Text("Registrar meta semanal"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const CompromisoScreen(),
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
                title: const Text("Consejos"),
                subtitle: const Text("Recomendaciones saludables"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const ConsejosScreen(),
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

class HabitosScreen extends StatelessWidget {
  const HabitosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List habitos = [
      {
        "nombre": "Tomar Agua",
        "beneficio": "Mejora la hidratación",
        "frecuencia": "8 vasos diarios",
        "icono": Icons.water_drop,
      },
      {
        "nombre": "Caminar",
        "beneficio": "Fortalece el corazón",
        "frecuencia": "30 min diarios",
        "icono": Icons.directions_walk,
      },
      {
        "nombre": "Dormir Bien",
        "beneficio": "Mejora la recuperación",
        "frecuencia": "8 horas diarias",
        "icono": Icons.bed,
      },
      {
        "nombre": "Consumir Frutas",
        "beneficio": "Aporta vitaminas",
        "frecuencia": "Todos los días",
        "icono": Icons.apple,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Lista de Hábitos",
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: const Color.fromARGB(255, 67, 160, 71),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: habitos.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      const Color.fromARGB(255, 67, 160, 71),
                  child: Icon(
                    habitos[index]["icono"] as IconData,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  habitos[index]["nombre"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "Beneficio: ${habitos[index]["beneficio"]}\n"
                  "Frecuencia: ${habitos[index]["frecuencia"]}",
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CompromisoScreen extends StatefulWidget {
  const CompromisoScreen({super.key});

  @override
  State<CompromisoScreen> createState() => _CompromisoScreenState();
}

class _CompromisoScreenState extends State<CompromisoScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Compromiso Personal",
          style: TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 33, 150, 243),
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
                color: Color.fromARGB(255, 33, 150, 243),
              ),

              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nombre del usuario",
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
                  labelText: "Hábito que desea mejorar",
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
                  labelText: "Meta semanal",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 5) {
                    return "Mínimo 5 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Motivo personal",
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
                      const Color.fromARGB(255, 33, 150, 243),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Compromiso registrado correctamente",
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Guardar Compromiso",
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

class ConsejosScreen extends StatelessWidget {
  const ConsejosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Consejos",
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
                leading: Icon(Icons.favorite,
                    color: Colors.red),
                title: Text(
                    "Realiza actividad física diariamente."),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.favorite,
                    color: Colors.red),
                title: Text(
                    "Consume frutas y verduras."),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.favorite,
                    color: Colors.red),
                title: Text(
                    "Bebe suficiente agua durante el día."),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.favorite,
                    color: Colors.red),
                title: Text(
                    "Descansa al menos 8 horas."),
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