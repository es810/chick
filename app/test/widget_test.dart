import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:chicken_farm/main.dart';
import 'package:chicken_farm/services/storage_service.dart';
import 'package:chicken_farm/services/sync_service.dart';

class _LoginTestSync extends Fake implements SyncService {
  @override
  void startAutoSync() {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('App loads login screen', (tester) async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});

    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          syncServiceProvider.overrideWithValue(_LoginTestSync()),
          sharedPreferencesProvider.overrideWithValue(prefs),
          storageServiceProvider.overrideWithValue(
            StorageService(prefs, const FlutterSecureStorage()),
          ),
        ],
        child: const ChickenFarmApp(),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byIcon(Icons.egg_alt), findsWidgets);

    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
