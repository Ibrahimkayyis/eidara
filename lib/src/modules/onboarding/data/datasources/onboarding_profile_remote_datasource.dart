import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:injectable/injectable.dart';

/// Best-effort Firestore sync for optional onboarding profile data (`UF-03`).
///
/// Failures are swallowed intentionally because local persistence is the source
/// of truth and offline onboarding must never be blocked (`Rules.md` §16.4).
@lazySingleton
class OnboardingProfileRemoteDataSource {
  const OnboardingProfileRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> syncProfileBestEffort(
    String uid,
    OnboardingProfile profile,
  ) async {
    try {
      await _firestore.collection('users').doc(uid).set({
        'profile': {
          'unit': profile.unit.name,
          'gender': profile.gender?.name,
          'heightCm': profile.heightCm,
          'weightKg': profile.weightKg,
        },
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on Object {
      // Best-effort cloud sync; never block onboarding when offline.
    }
  }
}
