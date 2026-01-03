import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final User user;
  AuthSuccess(this.user);
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> signup(String email, String password) async {
    emit(AuthLoading());
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = cred.user;
      if (user == null) {
        emit(AuthError("Signup failed: user is null"));
        return;
      }
      emit(AuthSuccess(user));
    } on FirebaseAuthException catch (e) {
      // ✅ هذا أهم سطر: نطلع code + message
      emit(AuthError("FirebaseAuthException: ${e.code} | ${e.message}"));
    } catch (e) {
      emit(AuthError("Unknown error: $e"));
    }
  }

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = cred.user;
      if (user == null) {
        emit(AuthError("Login failed: user is null"));
        return;
      }
      emit(AuthSuccess(user));
    } on FirebaseAuthException catch (e) {
      emit(AuthError("FirebaseAuthException: ${e.code} | ${e.message}"));
    } catch (e) {
      emit(AuthError("Unknown error: $e"));
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    emit(AuthInitial());
  }
}
