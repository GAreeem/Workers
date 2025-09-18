import 'package:flutter/material.dart';
import 'Worker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trabajadores',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Gestión de Trabajadores'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Worker> trabajadores = [];
  final TextEditingController _idCtrl = TextEditingController();
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _apellidosCtrl = TextEditingController();
  final TextEditingController _edadCtrl = TextEditingController();

  void _addWorker() {
    if (_idCtrl.text.isEmpty ||
        _nombreCtrl.text.isEmpty ||
        _apellidosCtrl.text.isEmpty ||
        _edadCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("llena todos los campos")),
      );
      return;
    }

    final int id = int.tryParse(_idCtrl.text) ?? -1;
    final int edad = int.tryParse(_edadCtrl.text) ?? -1;
    if (trabajadores.any((w) => w.id == id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("El ID ya está registrado")),
      );
      return;
    }
    if (edad < 18) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Solo mayores de edad")),
      );
      return;
    }

    setState(() {
      trabajadores.add(
        Worker(
          id,
          _nombreCtrl.text.trim(),
          _apellidosCtrl.text.trim(),
          edad,
        ),
      );
    });

    _idCtrl.clear();
    _nombreCtrl.clear();
    _apellidosCtrl.clear();
    _edadCtrl.clear();
  }

  void _eliminarUltimo() {
    if (trabajadores.isNotEmpty) {
      setState(() {
        trabajadores.removeLast();
      });
    }
  }

  Widget _getWorkers() {
    if (trabajadores.isEmpty) {
      return const Text("No hay trabajadores registrados.");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        const Text("Lista Trabajadores:",
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ...trabajadores.map(
          (w) => Text(
            "- ID: ${w.id}, ${w.nombre} ${w.apellidos}, Edad: ${w.edad}",
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
         // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        padding: const EdgeInsets.all(16),
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          children: <Widget>[
            _getWorkers(),
            const SizedBox(height: 20),

            TextField(
              controller: _idCtrl,
              decoration: const InputDecoration(
                labelText: 'ID',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),

            TextField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: _apellidosCtrl,
              decoration: const InputDecoration(
                labelText: 'Apellidos',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: _edadCtrl,
              decoration: const InputDecoration(
                labelText: 'Edad',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _addWorker,
                child: const Text("Agregar Trabajador"),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _eliminarUltimo,
                child: const Text("Eliminar Último"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
