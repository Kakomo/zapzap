import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/status/domain/entities/status_entity.dart';
import 'package:zapzap/features/status/domain/usecases/get_status_contacts.dart';
import 'package:zapzap/features/status/presentation/providers/status_providers.dart';

final statusNotifierProvider =
    StateNotifierProvider<StatusNotifier, AsyncValue<List<StatusEntity>>>(
  (ref) => StatusNotifier(ref.watch(getStatusContactsUseCaseProvider)),
);

class StatusNotifier extends StateNotifier<AsyncValue<List<StatusEntity>>> {
  final GetStatusContacts _getStatusContacts;

  StatusNotifier(this._getStatusContacts)
      : super(const AsyncValue.loading()) {
    loadStatuses();
  }

  Future<void> loadStatuses() async {
    state = const AsyncValue.loading();
    final result = await _getStatusContacts(const NoParams());
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (statuses) => state = AsyncValue.data(statuses),
    );
  }
}
