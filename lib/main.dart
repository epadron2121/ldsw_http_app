import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HTTP Requests Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PokemonScreen(),
    );
  }
}

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  Map<String, dynamic>? pokemonData;
  bool isLoading = false;

  Future<void> fetchPokemon() async {
    setState(() => isLoading = true);
    final response =
        await http.get(Uri.parse('https://pokeapi.co/api/v2/pokemon/pikachu'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        pokemonData = data;
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      throw Exception('Error al obtener datos del Pokémon');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchPokemon(); // carga automática al abrir la app
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LDSW 3.6 - Peticiones HTTP')),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : pokemonData == null
                ? const Text('No se pudieron cargar los datos')
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        pokemonData!['sprites']['front_default'],
                        height: 120,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Nombre: ${pokemonData!['name'].toString().toUpperCase()}',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text('Altura: ${pokemonData!['height']}'),
                      Text('Peso: ${pokemonData!['weight']}'),
                    ],
                  ),
      ),
    );
  }
}
