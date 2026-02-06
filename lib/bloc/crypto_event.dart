import 'package:equatable/equatable.dart';

abstract class CryptoEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchCryptoData extends CryptoEvent {}

class FetchTopPerformingCoins extends CryptoEvent {}

class FetchHighLowVolatilityCoins extends CryptoEvent {}

class FetchATHATLCoins extends CryptoEvent {}

class FetchMarketCapCoins extends CryptoEvent {}

class SubmissionForm extends CryptoEvent {
  final String name;
  final String email;
  final String message;

  SubmissionForm(
      {required this.name, required this.email, required this.message});

  @override
  List<Object> get props => [name, email, message];
}
