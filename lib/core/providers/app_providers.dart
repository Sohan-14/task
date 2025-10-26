import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../storage/secure/secure_token_storage_impl.dart';

final Provider<FlutterSecureStorage> secureStorageProvider =
    Provider<FlutterSecureStorage>((Ref ref) {
      return const FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
        iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
      );
    });

// 2. Auth Infrastructure Providers
final Provider<SecureTokenStorageImpl> secureTokenStorageProvider =
    Provider<SecureTokenStorageImpl>((Ref ref) {
      final FlutterSecureStorage secureStorage = ref.watch(
        secureStorageProvider,
      );
      return SecureTokenStorageImpl(secureStorage);
    });
