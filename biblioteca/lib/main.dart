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
      title: "Biblioteca Personal",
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
        title: const Text("Biblioteca Personal"),
        backgroundColor: const Color.fromARGB(255, 199, 82, 82),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Icon(
              Icons.library_books,
              size: 100,
              color: Color.fromARGB(255, 87, 33, 33),
            ),
            const SizedBox(height: 15),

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
                  Icons.menu_book,
                  color: Color.fromARGB(255, 41, 77, 42),
                ),
                title: const Text("Lista de Libros"),
                subtitle: const Text("Consultar libros disponibles"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(context, const ListaLibrosScreen());
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.add_circle,
                  color: Color.fromARGB(255, 53, 71, 85),
                ),
                title: const Text("Registrar Libro"),
                subtitle: const Text("Agregar un nuevo libro"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(context, const RegistroLibroScreen());
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.info,
                  color: Colors.redAccent,
                ),
                title: const Text("Normas de Préstamo"),
                subtitle: const Text("Consultar reglas"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(context, const NormasScreen());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListaLibrosScreen extends StatelessWidget {
  const ListaLibrosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> libros = [
      {
        "titulo": "La rebelión de la reina",
        "autor": "Rebecca Ross",
        "estado": "Disponible",
      },
      {
        "titulo": "Satanás",
        "autor": "Mario Mendoza",
        "estado": "Prestado",
      },
      {
        "titulo": "Viaje al centro de la tierra",
        "autor": "Julio Verne",
        "estado": "Disponible",
      },
      {
        "titulo": "El arte de la guerra",
        "autor": "Sun Tzu",
        "estado": "Prestado",
      },
      {
        "titulo": "Alas de Sangre",
        "autor": "Rebecca Yarros",
        "estado": "Disponible",
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Libros"),
        backgroundColor: Color.fromARGB(255, 199, 82, 82),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: libros.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: Icon(
                      libros[index]["estado"] == "Disponible"
                          ? Icons.check_circle
                          : Icons.cancel,
                      color: libros[index]["estado"] == "Disponible"
                          ? Colors.green
                          : Colors.red,
                    ),
                    title: Text(libros[index]["titulo"]),
                    subtitle: Text(
                      "Autor: ${libros[index]["autor"]}\nEstado: ${libros[index]["estado"]}",
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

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

class RegistroLibroScreen extends StatefulWidget {
  const RegistroLibroScreen({super.key});

  @override
  State<RegistroLibroScreen> createState() => _RegistroLibroScreenState();
}

class _RegistroLibroScreenState extends State<RegistroLibroScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController tituloController =
      TextEditingController();

  final TextEditingController autorController =
      TextEditingController();

  final TextEditingController categoriaController =
      TextEditingController();

  final TextEditingController anioController =
      TextEditingController();

  String resultado = '';

  void registrarLibro() {
    if (formKey.currentState!.validate()) {
      setState(() {
        resultado =
            "Libro registrado: ${tituloController.text} de ${autorController.text}";
      });
    }
  }

  void limpiar() {
    setState(() {
      tituloController.clear();
      autorController.clear();
      categoriaController.clear();
      anioController.clear();
      resultado = '';
    });
  }

  @override
  void dispose() {
    tituloController.dispose();
    autorController.dispose();
    categoriaController.dispose();
    anioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registrar Libro"),
        backgroundColor: Color.fromARGB(255, 199, 82, 82),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const Icon(
                Icons.book,
                size: 90,
                color: Color.fromARGB(255, 55, 74, 90),
              ),

              const SizedBox(height: 20),

              const Text(
                "Registro de Libro",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: tituloController,
                decoration: const InputDecoration(
                  labelText: "Título",
                  prefixIcon: Icon(Icons.book),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El título es obligatorio";
                  }

                  if (value.length < 3) {
                    return "Mínimo 3 caracteres";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: autorController,
                decoration: const InputDecoration(
                  labelText: "Autor",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El autor es obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: categoriaController,
                decoration: const InputDecoration(
                  labelText: "Categoría",
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "La categoría es obligatoria";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: anioController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Año de publicación",
                  prefixIcon: Icon(Icons.calendar_month),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El año es obligatorio";
                  }

                  if (value.length != 4) {
                    return "Debe tener 4 dígitos";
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
                      registrarLibro();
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
                    borderRadius: BorderRadius.circular(10),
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

class NormasScreen extends StatelessWidget {
  const NormasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Normas de Préstamo"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Icon(
              Icons.info,
              size: 90,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            const Text(
              "Normas de Préstamo",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "1. Los libros se prestan por máximo 15 días.\n\n"
              "2. Deben devolverse en buen estado.\n\n"
              "3. No se permite prestar el mismo libro a dos personas al mismo tiempo.\n\n"
              "4. El retraso en la entrega puede generar sanciones.",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.justify,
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