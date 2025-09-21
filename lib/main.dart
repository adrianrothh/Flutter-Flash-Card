import 'package:flutter/material.dart';

void main() {
  runApp(const FlashcardsApp());
}

class FlashcardsApp extends StatelessWidget {
  const FlashcardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcards',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green, // fundo do botão
            foregroundColor: Colors.white, // texto/ícone do botão
          ),
        ),
      ),
      home: const LanguageSelectionPage(),
    );
  }
}

class LanguageSelectionPage extends StatelessWidget {
  const LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Escolha o idioma")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text("Português - Inglês"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FlashcardPage(language: "inglês"),
                  ),
                );
              },
            ),
            ElevatedButton(
              child: const Text("Português - Espanhol"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FlashcardPage(language: "espanhol"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class FlashcardPage extends StatefulWidget {
  final String language;
  const FlashcardPage({super.key, required this.language});

  @override
  State<FlashcardPage> createState() => _FlashcardPageState();
}

class _FlashcardPageState extends State<FlashcardPage> {
  int index = 0;
  bool showTranslation = false;

  // Palavras em memória
  final words = [
    {"pt": "Arroz", "inglês": "Rice", "espanhol": "Arroz"},
    {"pt": "Bem-vindo", "inglês": "Welcome", "espanhol": "Bienvenido"},
    {"pt": "Bonito", "inglês": "Beautiful", "espanhol": "Bonito"},
    {"pt": "Certo", "inglês": "Right", "espanhol": "Correcto"},
    {"pt": "Careca", "inglês": "Bald", "espanhol": "Calvo"},
    {"pt": "Molho", "inglês": "Sauce", "espanhol": "Salsa"},
    {"pt": "Batizado", "inglês": "Baptism", "espanhol": "Bautizo"},
    {"pt": "Espada", "inglês": "Sword", "espanhol": "Espada"},
    {"pt": "Mesa", "inglês": "Table", "espanhol": "Mesa"},
    {"pt": "Temperatura", "inglês": "Temperature", "espanhol": "Temperatura"},
  ];

  void nextCard() {
    setState(() {
      if (index < words.length - 1) {
        index++;
        showTranslation = false;
      }
    });
  }

  void previousCard() {
    setState(() {
      if (index > 0) {
        index--;
        showTranslation = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentWord = words[index];
    return Scaffold(
      appBar: AppBar(title: Text("Flashcards (${widget.language})")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              currentWord["pt"]!,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            if (showTranslation)
              Text(
                currentWord[widget.language]!,
                style: const TextStyle(
                  fontSize: 28,
                  color: Color.fromARGB(255, 13, 221, 41),
                ),
              ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showTranslation = !showTranslation;
                });
              },
              child: Text(
                showTranslation ? "Ocultar tradução" : "Mostrar tradução",
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: previousCard,
                  child: const Text("Anterior"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: nextCard,
                  child: const Text("Próximo"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
