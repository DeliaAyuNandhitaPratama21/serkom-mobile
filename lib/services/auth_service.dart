import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ==========================
  // CURRENT USER
  // ==========================
  User? get currentUser => _auth.currentUser;

  // ==========================
  // AUTH STATE
  // ==========================
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ==========================
  // REGISTER
  // ==========================
  Future<UserCredential> register({
    required String email,
    required String password,
  }) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // ==========================
  // LOGIN
  // ==========================
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // ==========================
  // RESET PASSWORD
  // ==========================
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(
      email: email.trim(),
    );
  }

  // ==========================
  // UPDATE DISPLAY NAME
  // ==========================
  Future<void> updateDisplayName(String name) async {
    await currentUser?.updateDisplayName(name);
  }

  // ==========================
  // RELOAD USER
  // ==========================
  Future<void> reloadUser() async {
    await currentUser?.reload();
  }

  // ==========================
  // EMAIL VERIFIED
  // ==========================
  bool get isEmailVerified {
    return currentUser?.emailVerified ?? false;
  }

  // ==========================
  // LOGOUT
  // ==========================
  Future<void> logout() async {
    await _auth.signOut();
  }
}