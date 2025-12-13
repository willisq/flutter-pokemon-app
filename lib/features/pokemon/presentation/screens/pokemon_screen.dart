import 'package:flutter/material.dart';
import 'package:pokemon_app/features/pokemon/presentation/screens/captured_pokemon_screen.dart';
import 'package:pokemon_app/features/pokemon/presentation/screens/search_screen.dart';

class PokemonsScreen extends StatefulWidget {
  const PokemonsScreen({super.key});

  @override
  State<PokemonsScreen> createState() => _PokemonsScreenState();
}

class _PokemonsScreenState extends State<PokemonsScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = <Widget>[
    const SearchScreen(),
    const CapturedPokemonScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokemon App')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        indicatorColor: Colors.indigoAccent,
        selectedIndex: _selectedIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.search),
            icon: Icon(Icons.search_outlined),
            label: "Buscar Pokemon",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.catching_pokemon,),
            icon: Icon(Icons.catching_pokemon_outlined),
            label: "Capturados",
          ),
        ],
      ),
    );
  }
}
