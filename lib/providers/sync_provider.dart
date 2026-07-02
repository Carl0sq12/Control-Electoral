import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:control_electoral/providers/providers.dart';

final pendingSyncCountProvider = FutureProvider<int>(
  (ref) => ref.read(localDbProvider).getPendingCount(),
);

final connectivityProvider = StreamProvider<List<ConnectivityResult>>(
  (_) => Connectivity().onConnectivityChanged,
);

class SyncNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  SyncNotifier(this._ref) : super(const AsyncValue.data(null)) {
    // Auto-sync al recuperar conectividad (puntaje extra)
    _ref.listen(connectivityProvider, (_, next) {
      next.whenData((results) {
        final tieneConexion = results.any((r) =>
            r == ConnectivityResult.wifi ||
            r == ConnectivityResult.mobile ||
            r == ConnectivityResult.ethernet);
        if (tieneConexion) {
          sync();
        }
      });
    });
  }

  Future<void> sync() async {
    // No sincronizar si ya está en progreso
    if (state is AsyncLoading) return;

    final count = await _ref.read(localDbProvider).getPendingCount();
    if (count == 0) return;

    state = const AsyncValue.loading();
    final result = await _ref.read(syncOfflineUseCaseProvider).call();

    if (result.failure != null) {
      state = AsyncValue.error(result.failure!.message, StackTrace.current);
    } else {
      state = const AsyncValue.data(null);
      _ref.invalidate(pendingSyncCountProvider);
    }
  }
}

final syncNotifierProvider =
    StateNotifierProvider<SyncNotifier, AsyncValue<void>>(
  (ref) => SyncNotifier(ref),
);