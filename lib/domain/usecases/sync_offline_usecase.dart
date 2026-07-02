import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';

class SyncOfflineUseCase {
  final ActasRepository _repository;
  SyncOfflineUseCase(this._repository);

  Future<({int synced, Failure? failure})> call() async {
    try {
      await _repository.syncActasPendientes();
      return (synced: 1, failure: null);
    } catch (e) {
      return (synced: 0, failure: ServerFailure('Error al sincronizar: $e'));
    }
  }
}