// part of 'donate_bloc.dart';
import 'package:meta/meta.dart';

@immutable
abstract class DonateState {}

 class DonateInitialState extends DonateState {}

abstract class DonateActionState extends DonateState{}

class DonateLoadingState extends DonateState{}

class DonateSuccessState extends DonateState{}

class DonateFailureState extends DonateState{
  final String error;

  DonateFailureState({required this.error});
}
