import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_database/firebase_database.dart';


import 'donate_event.dart';
import 'donate_state.dart';

class DonateBloc extends Bloc<DonateEvent, DonateState> {
  final databaseRef = FirebaseDatabase.instance.ref("donors");

  DonateBloc() : super(DonateInitialState()) {
    on<SubmitDonationEvent>((event, emit) async {
      emit(DonateLoadingState());

      try {
        final newRef = databaseRef.push();
        await newRef.set({
          "name": event.name,
          "bloodGroup": event.bloodGroup,
          "phone": event.phone,
          "city": event.city,
          "lastDonation": event.lastDonationDate,
        });
        emit(DonateSuccessState());
      } catch (e) {
        emit(DonateFailureState(error: e.toString()));
      }
    });
  }
}
