import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/future_providers.dart';

class FutureProviderScreen extends ConsumerWidget {
  const FutureProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pokemonName = ref.watch(pokemonNameProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Future Provider')),
      body: Center(
        child: pokemonName.when(
          data: (data) => Text(data),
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
              ref.read(pokemonIdProvider.notifier).nextId();
            },
          ),
          FloatingActionButton(
            child: const Icon(Icons.arrow_back),
            onPressed: () {
              // ref.invalidate(pokemonNameProvider);
              ref.read(pokemonIdProvider.notifier).prevId();
            },
          ),
        ],
      ),
    );
  }
}
