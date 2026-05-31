// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(StudentNotifier)
const studentProvider = StudentNotifierProvider._();

final class StudentNotifierProvider
    extends $NotifierProvider<StudentNotifier, List<StudentModel>> {
  const StudentNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'studentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$studentNotifierHash();

  @$internal
  @override
  StudentNotifier create() => StudentNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<StudentModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<StudentModel>>(value),
    );
  }
}

String _$studentNotifierHash() => r'470e38db17fc1b9fbc1d92d1a390b0cab077e6c2';

abstract class _$StudentNotifier extends $Notifier<List<StudentModel>> {
  List<StudentModel> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<StudentModel>, List<StudentModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<StudentModel>, List<StudentModel>>,
              List<StudentModel>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
