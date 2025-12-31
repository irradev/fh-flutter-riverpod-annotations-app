import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/providers.dart';

class FamilyFutureScreen extends ConsumerStatefulWidget {
  const FamilyFutureScreen({super.key});

  @override
  ConsumerState<FamilyFutureScreen> createState() => _FamilyFutureScreenState();
}

class _FamilyFutureScreenState extends ConsumerState<FamilyFutureScreen> {
  int pokemonId = 1;
  @override
  Widget build(BuildContext context) {
    final pokemonNameAsync = ref.watch(pokemonNameByIdProvider(pokemonId));
    return Scaffold(
      appBar: AppBar(title: const Text('Family Future Provider')),
      body: Center(
        child: pokemonNameAsync.when(
          data: (data) => Text('$pokemonId - $data'),
          loading: () => const CircularProgressIndicator(),
          error: (error, stackTrace) => Text(error.toString()),
        ),
      ),
      floatingActionButton: Column(
        spacing: 10,
        mainAxisAlignment: .end,
        children: [
          FloatingActionButton(
            heroTag: 'next',
            child: const Icon(Icons.arrow_forward),
            onPressed: () {
              setState(() {
                pokemonId++;
              });
            },
          ),
          FloatingActionButton(
            child: const Icon(Icons.arrow_back),
            onPressed: () {
              setState(() {
                pokemonId--;
              });
            },
          ),
        ],
      ),
    );
  }
}
