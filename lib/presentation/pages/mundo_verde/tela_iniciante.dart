
import 'package:flutter/material.dart';

class NivelIniciantePage extends StatelessWidget {
  const NivelIniciantePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFA8E6CF),
              Color(0xFFDCEDC1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Título
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  "Nível iniciante",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[900],
                  ),
                ),
              ),

              // Botões de opções
              Column(
                children: [
                  _buildOptionButton(
                    context,
                    "ESTRUTURA DAS PLANTAS\n(MORFOLOGIA)",
                    goToMorfologia: true, // <-- aqui habilitamos a navegação
                  ),
                  const SizedBox(height: 16),
                  _buildOptionButton(
                    context,
                    "PROCESSOS E FUNÇÕES\n(FISIOLOGIA)",
                  ),
                  const SizedBox(height: 16),
                  _buildOptionButton(
                    context,
                    "INTERAÇÕES COM O\nMEIO AMBIENTE\n(ECOLOGIA)",
                  ),
                ],
              ),

              // Botão inferior
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow[700],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                  ),
                  onPressed: () {
                    // ação para mudar de nível
                  },
                  child: const Text(
                    "Mudar de nível",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton(BuildContext context, String text, {bool goToMorfologia = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.green, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        ),
        onPressed: () {
          if (goToMorfologia) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MorfologiaPage()),
            );
          }
        },
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}

// NOVA PÁGINA DE MORFOLOGIA

class MorfologiaPage extends StatelessWidget {
  const MorfologiaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Morfologia das Plantas'),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: const [
            PlantCard(
              title: "Folhas",
              icon: Icons.eco,
              text:
                  "As folhas realizam a fotossíntese, respiração e transpiração. Possuem estômatos que controlam a troca de gases.",
              imageUrl:
                  "https://static.todamateria.com.br/upload/fo/lh/folha-cke.jpg",
            ),
            PlantCard(
              title: "Raízes",
              icon: Icons.grass,
              text:
                  "As raízes fixam a planta no solo e absorvem água e sais minerais. Também armazenam nutrientes.",
              imageUrl:
                  "https://static.todamateria.com.br/upload/ra/iz/raizes-cke.jpg",
            ),
            PlantCard(
              title: "Caules",
              icon: Icons.nature,
              text:
                  "O caule sustenta a planta, transporta água e nutrientes, e pode armazenar substâncias.",
              imageUrl:
                  "https://static.todamateria.com.br/upload/ca/ul/caule-cke.jpg",
            ),
            PlantCard(
              title: "Flores",
              icon: Icons.local_florist,
              text:
                  "As flores são órgãos reprodutivos das angiospermas. Podem ser hermafroditas e possuem estruturas como estames e carpelos.",
              imageUrl:
                  "https://static.todamateria.com.br/upload/fl/or/flower-cke.jpg",
            ),
            PlantCard(
              title: "Frutos",
              icon: Icons.apple,
              text:
                  "Os frutos geralmente se formam após a fecundação, a partir do ovário, e contêm sementes.",
              imageUrl:
                  "https://static.todamateria.com.br/upload/fr/ut/fruto-cke.jpg",
            ),
          ],
        ),
      ),
    );
  }
}

// Widget para cada parte da planta
class PlantCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String text;
  final String imageUrl;

  const PlantCard({
    super.key,
    required this.title,
    required this.icon,
    required this.text,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      color: Colors.green[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          ListTile(
            leading: Icon(icon, color: Colors.green[800], size: 30),
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

