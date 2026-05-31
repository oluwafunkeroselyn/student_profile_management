// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'welcome_message.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(welcomeMessage)
const welcomeMessageProvider = WelcomeMessageProvider._();

final class WelcomeMessageProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  const WelcomeMessageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'welcomeMessageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$welcomeMessageHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return welcomeMessage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$welcomeMessageHash() => r'117c1b88c29d35e3e1e629d98a1ebb30eb773285';
