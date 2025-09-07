import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:meta/meta.dart';

import '../../model/donor_model.dart';

part 'donor_event.dart';
part 'donor_state.dart';

class DonorBloc extends Bloc<DonorEvent, DonorState> {
  final databaseRef = FirebaseDatabase.instance.ref('users');

  DonorBloc() : super(DonorInitial()) {
    on<DonorFetchEvent>(donorFetchEvent);
  }

  FutureOr<void> donorFetchEvent(
    DonorFetchEvent event,
    Emitter<DonorState> emit,
  ) async {
    emit(DonorLoadingState());
    try {
      final snapshot = await databaseRef.get();

      if (snapshot.exists) {
        final Map<dynamic, dynamic> donorsMap =
            snapshot.value as Map<dynamic, dynamic>;
        final donors =
            donorsMap.values
                .map((e) => DonorModel.fromJson(Map<String, dynamic>.from(e)))
                .toList();
        emit(DonorSuccessState(donors: donors));
      } else {
        emit(DonorSuccessState(donors: [])); // No Donors
      }
    } on FirebaseAuthException catch (e) {
      emit(DonorErrorState(message: e.message ?? 'Auth Error'));
    } catch (e) {
      emit(DonorErrorState(message: e.toString()));
    }
  }
}
