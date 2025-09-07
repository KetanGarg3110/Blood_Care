import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseDatabase firebaseDatabase = FirebaseDatabase.instance;

  AuthBloc() : super(AuthInitialState()) {
    on<LoggedInEvent>(loggedInEvent);
    on<RegisterEvent>(registerEvent);
  }

  FutureOr<void> loggedInEvent(
    LoggedInEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoadingState());
    try {
      await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      emit(AuthAuthenticatedState());
      if (kDebugMode) {
        print('User Successfully Login');
      }
    } catch (e) {
      emit(AuthUnauthenticatedState(e.toString()));
    }
  }

  FutureOr<void> registerEvent(
    RegisterEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoadingState());
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: event.email,
            password: event.password,
          );
      final uid = userCredential.user!.uid;
      final dbRef = firebaseDatabase.ref().child('users/$uid');

      await dbRef.set({
        'uid': uid,
        'name': event.name,
        'email': event.email,
        'age': event.age,
        'bloodGroup': event.bloodGroup,
        'phone': event.phone,
        'city': event.city,
        'latitude': event.latitude,
        'longitude': event.longitude,
        'createdAt': DateTime.now().toIso8601String(),
      });
      emit(AuthAuthenticatedState());
      if (kDebugMode) {
        print('User Successfully Registered');
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthUnauthenticatedState(e.message ?? 'Registration failed '));
    } catch (e) {
      emit(AuthUnauthenticatedState(e.toString()));
    }
  }
}
