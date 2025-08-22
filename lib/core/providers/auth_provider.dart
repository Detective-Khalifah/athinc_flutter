import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

part 'auth_provider.g.dart';

@riverpod
class Auth extends _$Auth {
  @override
  Stream<User?> build() {
    return FirebaseAuth.instance.authStateChanges();
  }

  Future<void> signInWithEmailAndPassword(String email, String password) async {
    await ref
        .read(authServiceProvider)
        .signInWithEmailAndPassword(email, password);
  }

  Future<void> signUpWithEmailAndPassword(String email, String password) async {
    await ref
        .read(authServiceProvider)
        .signUpWithEmailAndPassword(email, password);
  }

  Future<void> signInWithGoogle() async {
    await ref.read(authServiceProvider).signInWithGoogle();
  }

  Future<void> signOut() async {
    await ref.read(authServiceProvider).signOut();
  }

  Future<void> updateUserProfile(UserModel user) async {
    await ref.read(authServiceProvider).updateUserProfile(user);
  }
}

@riverpod
class CurrentUser extends _$CurrentUser {
  @override
  Future<UserModel?> build() async {
    final user = ref.watch(authProvider).value;
    if (user == null) return null;

    return ref.read(authServiceProvider).getUserData(user.uid);
  }
}
