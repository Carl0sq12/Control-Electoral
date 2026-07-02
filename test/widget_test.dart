import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';
import 'package:control_electoral/main.dart';
import 'package:control_electoral/providers/providers.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<UserProfile> login(String cedula, String password) {
    throw UnimplementedError();
  }

  @override
  Future<void> logout() async {}

  @override
  Future<UserProfile?> getCurrentUser() async => null;

  @override
  Future<void> changePassword(String newPassword,
      {String? oldPassword}) async {}

  @override
  Future<void> sendPasswordRecovery(String email) async {}

  @override
  Future<void> confirmPasswordRecovery({
    required String userId,
    required String secret,
    required String password,
  }) async {}

  @override
  Future<void> updateMustChangePassword(String userId, bool value) async {}
}

void main() {
  setUpAll(() async {
    // Cargar .env antes de cualquier test
    await dotenv.load(fileName: '.env');
  });

  testWidgets('App arranca sin errores', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWith((ref) => _FakeAuthRepository()),
        ],
        child: const ControlElectoralApp(),
      ),
    );
    // Verifica que la pantalla de carga o login aparece
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}