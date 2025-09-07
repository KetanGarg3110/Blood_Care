part of 'donor_bloc.dart';

 @immutable
 sealed class DonorState {}

 class DonorInitial extends DonorState {}

 abstract class DonorActionState extends DonorState{}

 class DonorLoadingState extends DonorActionState{}

 class DonorSuccessState extends DonorActionState{
  final List<DonorModel> donors;

  DonorSuccessState({required this.donors});
}

 class DonorErrorState extends DonorActionState{
  final String message;
   DonorErrorState({required this.message});
}

