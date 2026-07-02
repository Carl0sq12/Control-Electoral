import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/data/datasources/auth_datasource.dart';
import 'package:control_electoral/data/datasources/actas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_mesas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_recintos_datasource.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/data/datasources/organizaciones_datasource.dart';
import 'package:control_electoral/data/repositories/auth_repository_impl.dart';
import 'package:control_electoral/data/repositories/actas_repository_impl.dart';
import 'package:control_electoral/data/repositories/mesas_repository_impl.dart';
import 'package:control_electoral/data/repositories/recintos_repository_impl.dart';
import 'package:control_electoral/data/repositories/users_repository_impl.dart';
import 'package:control_electoral/data/repositories/organizaciones_repository_impl.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';
import 'package:control_electoral/domain/repositories/mesas_repository.dart';
import 'package:control_electoral/domain/repositories/recintos_repository.dart';
import 'package:control_electoral/domain/repositories/users_repository.dart';
import 'package:control_electoral/domain/repositories/organizaciones_repository.dart';
import 'package:control_electoral/domain/usecases/login_usecase.dart';
import 'package:control_electoral/domain/usecases/change_password_usecase.dart';
import 'package:control_electoral/domain/usecases/registrar_acta_usecase.dart';
import 'package:control_electoral/domain/usecases/validar_nitidez_usecase.dart';
import 'package:control_electoral/domain/usecases/validar_votos_usecase.dart';
import 'package:control_electoral/domain/usecases/sync_offline_usecase.dart';
import 'package:control_electoral/domain/usecases/crear_usuario_usecase.dart';

// ── Datasources ──────────────────────────────────────────────────────────
final authDatasourceProvider = Provider((_) => AuthDatasource());
final actasDatasourceProvider = Provider((_) => ActasDatasource());
final mesasDatasourceProvider = Provider((_) => AppwriteMesasDatasource());
final recintosDatasourceProvider =
    Provider((_) => AppwriteRecintosDatasource());
final localDbProvider = Provider((_) => LocalDbDatasource());
final organizacionesDatasourceProvider =
    Provider((_) => OrganizacionesDatasource());

// ── Repositorios ─────────────────────────────────────────────────────────
final authRepositoryProvider = Provider<AuthRepository>(
    (ref) => AuthRepositoryImpl(ref.read(authDatasourceProvider)));

final actasRepositoryProvider = Provider<ActasRepository>(
  (ref) => ActasRepositoryImpl(
    ref.read(actasDatasourceProvider),
    ref.read(localDbProvider),
    ref.read(mesasDatasourceProvider),
    ref.read(recintosDatasourceProvider),
  ),
);

final mesasRepositoryProvider = Provider<MesasRepository>(
  (ref) => MesasRepositoryImpl(
    ref.read(mesasDatasourceProvider),
    ref.read(localDbProvider),
  ),
);

final recintosRepositoryProvider = Provider<RecintosRepository>(
    (ref) => RecintosRepositoryImpl(ref.read(recintosDatasourceProvider)));

final usersRepositoryProvider =
    Provider<UsersRepository>((_) => UsersRepositoryImpl());

final organizacionesRepositoryProvider = Provider<OrganizacionesRepository>(
  (ref) => OrganizacionesRepositoryImpl(
    ref.read(organizacionesDatasourceProvider),
    ref.read(localDbProvider),
  ),
);

// ── Use Cases ─────────────────────────────────────────────────────────────
final loginUseCaseProvider =
    Provider((ref) => LoginUseCase(ref.read(authRepositoryProvider)));
final changePasswordUseCaseProvider =
    Provider((ref) => ChangePasswordUseCase(ref.read(authRepositoryProvider)));
final registrarActaUseCaseProvider = Provider((ref) => RegistrarActaUseCase(
      ref.read(actasRepositoryProvider),
      ref.read(localDbProvider),
    ));
final validarNitidezUseCaseProvider = Provider((_) => ValidarNitidezUseCase());
final validarVotosUseCaseProvider =
    Provider((_) => const ValidarVotosUseCase());
final syncOfflineUseCaseProvider =
    Provider((ref) => SyncOfflineUseCase(ref.read(actasRepositoryProvider)));
final crearUsuarioUseCaseProvider =
    Provider((ref) => CrearUsuarioUseCase(ref.read(usersRepositoryProvider)));
