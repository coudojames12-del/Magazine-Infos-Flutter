import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
    );
  }
}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink.shade700,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            print('Menu cliqué');
          },
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              print('Recherche cliquée');
            },
          ),
        ],
      ),
      body: Image.asset(
        'assets/images/images.jpg',
        width: double.infinity,
        fit: BoxFit.cover,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Tu as cliqué sur le bouton flottant !');
        },
        backgroundColor: Colors.pink,
        child: const Text('Click'),
      ),
    );
  }
}
