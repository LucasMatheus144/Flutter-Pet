import 'package:flutter/material.dart';
import 'CadastraPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _onMenuTap(BuildContext context, int index) {
    switch (index) {
      case 0:
       Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CadastraPage()),
      );
        break;
      case 1:
        Navigator.of(context).popUntil((route) => route.isFirst);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> pets = [
      {
        'nome': 'Toby',
        'descricao': 'Amável e brincalhão',
        'imagem':
            'https://imgs.jusbr.com/publications/images/aef45935d30764216023b35d5f576801',
      },
      {
        'nome': 'Luna',
        'descricao': 'Calma e carinhosa',
        'imagem':
            'https://imgs.jusbr.com/publications/images/aef45935d30764216023b35d5f576801',
      },
      {
        'nome': 'Max',
        'descricao': 'Cheio de energia!',
        'imagem':
            'https://imgs.jusbr.com/publications/images/aef45935d30764216023b35d5f576801',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('🐾 PetAdopt'),
        backgroundColor: Colors.indigoAccent,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF74ebd5), Color(0xFFACB6E5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: pets.length,
          itemBuilder: (context, index) {
            final pet = pets[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 6,
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image.network(
                      pet['imagem']!,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pet['nome']!,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          pet['descricao']!,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) => _onMenuTap(context, index),
        backgroundColor: Colors.white,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: 'Cadastrar Pet',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Logout'),
        ],
      ),
    );
  }
}
