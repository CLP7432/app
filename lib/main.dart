import 'package:flutter/material.dart';
import 'pagina_contador.dart';
import 'pagina_operaciones.dart';
import 'botones_page.dart';

void main() {
  runApp(const AplicacionGrupalApp());
}

class AplicacionGrupalApp extends StatelessWidget {
  const AplicacionGrupalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "AG5 Aplicación Integradora | Wiki | Equipo 1",
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const PaginaNavegacion(),
    );
  }
}

class PaginaNavegacion extends StatefulWidget {
  const PaginaNavegacion({super.key});

  @override
  State<PaginaNavegacion> createState() => _PaginaNavegacionState();
}

class _PaginaNavegacionState extends State<PaginaNavegacion> {
  int _indiceActual = 0;

  final List<Widget> _paginas =  [
    PaginaInicio(),
    const BotonesPage(),
    const PaginaContador(),
    PaginaOperaciones(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _paginas[_indiceActual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        onTap: (int indice) {
          setState(() {
            _indiceActual = indice;
          });
        },
        selectedItemColor: Colors.amberAccent,
        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.blueGrey[900],
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_button_outlined),
            activeIcon: Icon(Icons.smart_button),
            label: 'Botones',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timer_outlined),
            activeIcon: Icon(Icons.timer),
            label: 'Contador',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            activeIcon: Icon(Icons.calculate),
            label: 'Operaciones',
          ),
        ],
      ),
    );
  }
}

class PaginaInicio extends StatelessWidget {
  const PaginaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🏠 Inicio"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[900],
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24.0),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueGrey, Colors.black87],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: const [
              SizedBox(height: 20),
              Icon(Icons.school, color: Colors.amberAccent, size: 100),
              SizedBox(height: 20),
              Text(
                "UNIVERSIDAD DIGITAL DEL ESTADO DE HIDALGO",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.amberAccent),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                "Ingeniería de Software\nUnidad 3 | Manejo de componentes visuales",
                style: TextStyle(fontSize: 18, color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                "Integrantes del equipo:",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.lightBlueAccent),
              ),
              SizedBox(height: 10),
              Text(
                "• Diveny Emanuel Trinidad Campo\n"
                    "• Francisco Hernández Hernández\n"
                    "• Esteban Flores Hernández\n"
                    "• Marco Uriel Carrasco Hernández",
                style: TextStyle(fontSize: 16, color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}










