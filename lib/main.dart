import 'package:flutter/material.dart';

void main() {
  runApp(const GuiaReciclagemApp());
}

class GuiaReciclagemApp extends StatelessWidget {
  const GuiaReciclagemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Guia de Reciclagem - Caxias do Sul",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text("Guia de Reciclagem - Caxias do Sul"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Bem-vindo ao Guia de Reciclagem",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PontosColetaPage()),
                );
              },
              icon: const Icon(Icons.location_on),
              label: const Text("Pontos de Coleta"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SeparacaoResiduosPage()),
                );
              },
              icon: const Icon(Icons.recycling),
              label: const Text("Como Separar os Resíduos"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}

class PontosColetaPage extends StatelessWidget {
  const PontosColetaPage({super.key});

  final List<Map<String, String>> pontos = const [
    {"nome": "Ecoponto Cruzeiro", "endereco": "Rua Jacob Susin, 150"},
    {"nome": "PEV São José", "endereco": "Rua Atílio Andreazza, 999"},
    {"nome": "Contêiner Verde Centro", "endereco": "Av. Júlio de Castilhos"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pontos de Coleta"),
        backgroundColor: Colors.green.shade700,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pontos.length,
        itemBuilder: (context, index) {
          var p = pontos[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Colors.green),
              title: Text(p["nome"]!),
              subtitle: Text(p["endereco"]!),
            ),
          );
        },
      ),
    );
  }
}

class SeparacaoResiduosPage extends StatelessWidget {
  const SeparacaoResiduosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Como Separar os Resíduos"),
        backgroundColor: Colors.green.shade700,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text("Lixo Orgânico", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text("Restos de comida, cascas de frutas, borra de café, guardanapos sujos."),
          SizedBox(height: 15),

          Text("Recicláveis", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text("Papel, plástico limpo, vidro, metal, embalagens diversas."),
          SizedBox(height: 15),

          Text("Rejeitos", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text("Material não reciclável: papel higiênico, fraldas, esponjas."),
          SizedBox(height: 15),

          Text("Dicas Gerais", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text("• Lave embalagens antes de descartar."),
          Text("• Separe vidro quebrado com segurança."),
          Text("• Nunca misture orgânicos com recicláveis."),
        ],
      ),
    );
  }
}
