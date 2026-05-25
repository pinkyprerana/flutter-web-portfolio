import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'certification_provider.freezed.dart';
part 'certification_provider.g.dart';

@freezed
class CertificationState with _$CertificationState {
  const factory CertificationState({
    required List<bool> hovers,
  }) = _CertificationState;
}

@riverpod
class CertificationNotifier extends _$CertificationNotifier {
  @override
  CertificationState build() {
    return CertificationState(hovers: List.generate(11, (index) => false));
  }

  void onHover(int index, bool value) {
    final newHovers = List<bool>.from(state.hovers);
    newHovers[index] = value;
    state = state.copyWith(hovers: newHovers);
  }
}
