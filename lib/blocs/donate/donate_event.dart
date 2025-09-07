import 'package:meta/meta.dart';

@immutable
abstract class DonateEvent {}

class SubmitDonationEvent extends DonateEvent {
  final String name, bloodGroup, phone, city, lastDonationDate;

  SubmitDonationEvent({
    required this.name,
    required this.bloodGroup,
    required this.phone,
    required this.city,
    required this.lastDonationDate,
  });
}