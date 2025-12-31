import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../config/config.dart';

part 'future_providers.g.dart';

@Riverpod(keepAlive: true)
Future<String> pokemonName(Ref ref) async {
  // final pokemonRandomId = Random().nextInt(150);
  final pokemonId = ref.watch(pokemonIdProvider);
  final pokemonName = await PokemonInformation.getPokemonName(pokemonId);

  ref.onDispose(() {
    print('PokemonNameProvider dispose');
  });

  return pokemonName;
}

@Riverpod(keepAlive: true)
class PokemonId extends _$PokemonId {
  @override
  int build() => 1;

  void nextId() {
    state++;
  }

  void prevId() {
    if (state > 1) {
      state--;
    }
  }
}

// * Anteriormente llamados Family
@Riverpod(keepAlive: true)
Future<String> pokemonNameById(Ref ref, int pokemonId) async {
  final pokemonName = await PokemonInformation.getPokemonName(pokemonId);

  return pokemonName;
}
