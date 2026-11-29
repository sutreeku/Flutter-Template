import 'package:komandor_start/shared/storage/secure_storage.dart';

class OnboardingStorage {
  OnboardingStorage(this._storage);

  static const _completedKey = 'onboarding.completed';

  final SecureStorage _storage;

  Future<bool> isCompleted() async {
    final value = await _storage.read(key: _completedKey);
    return value == 'true';
  }

  Future<void> markCompleted() async {
    await _storage.write(key: _completedKey, value: 'true');
  }

  Future<void> clear() async {
    await _storage.delete(key: _completedKey);
  }
}
