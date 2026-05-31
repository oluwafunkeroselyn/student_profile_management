// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SearchQuery)
const searchQueryProvider = SearchQueryProvider._();

final class SearchQueryProvider extends $NotifierProvider<SearchQuery, String> {
  const SearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchQueryHash();

  @$internal
  @override
  SearchQuery create() => SearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$searchQueryHash() => r'67091f335c541a7cfc78d20fc02c3277c4ccc698';

abstract class _$SearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(filteredStudents)
const filteredStudentsProvider = FilteredStudentsProvider._();

final class FilteredStudentsProvider
    extends
        $FunctionalProvider<
          List<StudentModel>,
          List<StudentModel>,
          List<StudentModel>
        >
    with $Provider<List<StudentModel>> {
  const FilteredStudentsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredStudentsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredStudentsHash();

  @$internal
  @override
  $ProviderElement<List<StudentModel>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<StudentModel> create(Ref ref) {
    return filteredStudents(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<StudentModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<StudentModel>>(value),
    );
  }
}

String _$filteredStudentsHash() => r'761dc2c23fa8a9790cf6fe287c2151ffe894d04f';
