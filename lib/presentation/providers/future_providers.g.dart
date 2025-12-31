// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'future_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pokemonName)
final pokemonNameProvider = PokemonNameProvider._();

final class PokemonNameProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  PokemonNameProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonNameProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonNameHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return pokemonName(ref);
  }
}

String _$pokemonNameHash() => r'f2cdaa21be8481196fdbf724478f20ac2d3c9c9f';

@ProviderFor(PokemonId)
final pokemonIdProvider = PokemonIdProvider._();

final class PokemonIdProvider extends $NotifierProvider<PokemonId, int> {
  PokemonIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonIdHash();

  @$internal
  @override
  PokemonId create() => PokemonId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$pokemonIdHash() => r'dd211da55a74780b4df4508c3311b078492960e3';

abstract class _$PokemonId extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(pokemonNameById)
final pokemonNameByIdProvider = PokemonNameByIdFamily._();

final class PokemonNameByIdProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  PokemonNameByIdProvider._({
    required PokemonNameByIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'pokemonNameByIdProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pokemonNameByIdHash();

  @override
  String toString() {
    return r'pokemonNameByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    final argument = this.argument as int;
    return pokemonNameById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PokemonNameByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pokemonNameByIdHash() => r'13bb68fc301e67c9ed23cfeb7f61758dede7ee67';

final class PokemonNameByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<String>, int> {
  PokemonNameByIdFamily._()
    : super(
        retry: null,
        name: r'pokemonNameByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  PokemonNameByIdProvider call(int pokemonId) =>
      PokemonNameByIdProvider._(argument: pokemonId, from: this);

  @override
  String toString() => r'pokemonNameByIdProvider';
}
