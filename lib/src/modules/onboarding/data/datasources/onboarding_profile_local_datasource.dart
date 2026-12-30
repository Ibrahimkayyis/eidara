import 'dart:convert';

import 'package:eidara/src/core/error/exceptions.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// UID-scoped local persistence for optional onboarding profile data (`FR-008`–`FR-010`).
@lazySingleton
class OnboardingProfileLocalDataSource {
  const OnboardingProfileLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  static String _keyForUser(String uid) => 'eidara_onboarding_profile_$uid';

  OnboardingProfile? readProfile(String uid) {
    final raw = _prefs.getString(_keyForUser(uid));
    if (raw == null || raw.isEmpty) return null;

    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, Object?>) return null;

    final unitName = decoded['unit'] as String?;
    final genderName = decoded['gender'] as String?;
    final heightCm = (decoded['heightCm'] as num?)?.toDouble();
    final weightKg = (decoded['weightKg'] as num?)?.toDouble();

    return OnboardingProfile(
      unit: MeasurementUnit.values.firstWhere(
        (e) => e.name == unitName,
        orElse: () => MeasurementUnit.metric,
      ),
      gender: genderName == null
          ? null
          : ProfileGender.values.where((e) => e.name == genderName).firstOrNull,
      heightCm: heightCm,
      weightKg: weightKg,
    );
  }

  Future<void> writeProfile(String uid, OnboardingProfile profile) async {
    final payload = <String, Object?>{
      'unit': profile.unit.name,
      'gender': profile.gender?.name,
      'heightCm': profile.heightCm,
      'weightKg': profile.weightKg,
      'updatedAtUtc': DateTime.now().toUtc().toIso8601String(),
    };
    final saved = await _prefs.setString(_keyForUser(uid), jsonEncode(payload));
    if (!saved) {
      throw const LocalStorageException(
        'Failed to save onboarding profile locally.',
      );
    }
  }
}
