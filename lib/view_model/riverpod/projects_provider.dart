import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'projects_provider.freezed.dart';
part 'projects_provider.g.dart';

@freezed
class ProjectsState with _$ProjectsState {
  const factory ProjectsState({
    required List<bool> hovers,
  }) = _ProjectsState;
}

@riverpod
class ProjectsNotifier extends _$ProjectsNotifier {
  @override
  ProjectsState build() {
    return ProjectsState(hovers: List.generate(9, (index) => false));
  }

  void onHover(int index, bool value) {
    final newHovers = List<bool>.from(state.hovers);
    newHovers[index] = value;
    state = state.copyWith(hovers: newHovers);
  }
}
