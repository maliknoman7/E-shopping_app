// repositories/auth_repository.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

class AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Sign up user and create their Firestore document profile
  Future<UserCredential> signUpWithMobile({
    required String mobileNumber,
    required String password,
    required String role,
  }) async {
    // Convert mobile number to a mock email format so Firebase Auth accepts it easily
    final String mockEmail = "${mobileNumber.trim()}@fradelspies.com";
    print("Firebase Process: Attempting Auth creation for $mockEmail");

    // 1. Create user in Firebase Authentication
    UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: mockEmail,
      password: password,
    );

    // 2. Create the user profile inside your newly built Firestore database
    final User? user = userCredential.user;
    if (user != null) {
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'mobileNumber': mobileNumber.trim(),
        'role': role, // Store the user's role (e.g., "user" or "admin")
        'createdAt': FieldValue.serverTimestamp(),
        'hasCompletedOnboarding': true, // Tracks their onboarding status flag
      });
    }

    return userCredential;
  }
}