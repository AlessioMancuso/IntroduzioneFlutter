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
      title: 'La Smorfia Napoletana',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Tombola & Smorfia'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  // La Mappa completa della Smorfia Napoletana
  final Map<int, String> _smorfia = {
    1: "L'Italia", 2: "'A Piccerella", 3: "'A Gatta", 4: "'O Porco", 5: "'A Mano",
    6: "Guarda 'nterra", 7: "Vaso 'e terracotta", 8: "'A Madonna", 9: "'A Figliata", 10: "'E Fasulle",
    11: "'E Topini", 12: "'O Soldato", 13: "Sant'Antonio", 14: "'O 'Mbriaco", 15: "'O Guaglione",
    16: "'O Culo", 17: "'A Disgrazia", 18: "'O Sangue", 19: "'A Risata", 20: "'A Festa",
    21: "'A Donna annura", 22: "'O Pazzo", 23: "'O Scemo", 24: "'A Guardia", 25: "Natale",
    26: "Nanninella", 27: "'O Pitale", 28: "'E Zizze", 29: "'O Pate d' 'e Ccriature", 30: "'E Ppalle d' 'o Tenente",
    31: "'O Padrone 'e Casa", 32: "'O Capitone", 33: "L'Anni 'e Cristo", 34: "'A Capa", 35: "L'Aucelluzzo",
    36: "'O Castetiello", 37: "'O Monaco", 38: "'E Ppenniente", 39: "'A Funa 'nganna", 40: "'A Paposcia",
    41: "'O Curtiello", 42: "'O Cafè", 43: "Onna Peppa fore 'o Barcone", 44: "'E Ccancelle", 45: "'O Vino bbuono",
    46: "Denare", 47: "'O Muorto", 48: "'O Muorto che parla", 49: "'O Pezzente", 50: "'O Pane",
    51: "'O Giardino", 52: "'A Mamma", 53: "'O Viecchio", 54: "'O Cappiello", 55: "'A Museca",
    56: "'A Caduta", 57: "'O Scartellato", 58: "'O 'Rregalo", 59: "'E Pile", 60: "Se lamente",
    61: "'O Cacciatore", 62: "'O Sciatatore", 63: "'A Sposa", 64: "'A Sciammeria", 65: "'O Chianto",
    66: "'E ddoje Zetelle", 67: "'O Totaro dint' 'o Piatto", 68: "'A Zuppa cotta", 69: "Sott'e 'Ncoppa", 70: "'O Palazzo",
    71: "L'Ommo 'e Merda", 72: "'A Maraviglia", 73: "'O Spitale", 74: "'A Grotta", 75: "Pullecenella",
    76: "'A Fontana", 77: "'E Ggamma d' 'e Donne", 78: "'A Bella Figliola", 79: "'O Mariuolo", 80: "'A Vocca",
    81: "'E Sciure", 82: "'O Setaccio", 83: "'O Maletiempo", 84: "'A Chiesa", 85: "Ll'Aneme 'o Priatorio",
    86: "'A Puteca", 87: "'E Perucchie", 88: "'E Casecavalle", 89: "'A Vecchia", 90: "'A Paura"
  };

  void _incrementCounter() {
    setState(() {
      // Facciamo in modo che dopo 90 ricominci da 1
      if (_counter >= 90) {
        _counter = 1;
      } else {
        _counter++;
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetCounter,
            tooltip: 'Reset',
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Numero estratto:',
              style: TextStyle(fontSize: 18),
            ),
            // Il numero con il colore dinamico (Pari/Dispari)
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: 100,
                fontWeight: FontWeight.bold,
                color: (_counter % 2 == 0) ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 10),
            // Il significato della Smorfia
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _counter == 0 ? "Premi il tasto per estrarre" : (_smorfia[_counter] ?? ""),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 32,
                  fontStyle: FontStyle.italic,
                  color: Colors.brown,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.large(
        onPressed: _incrementCounter,
        tooltip: 'Estrai Numero',
        child: const Icon(Icons.casino, size: 40),
      ),
    );
  }
}