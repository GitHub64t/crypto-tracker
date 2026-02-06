import 'package:crypto_tracker/model/cryptoModel.dart';
import 'package:equatable/equatable.dart';
abstract class CryptoState  extends Equatable{
    @override
  List<Object> get props => [];
}

class CryptoInitial extends CryptoState {}

class CryptoLoading extends CryptoState {}

class CryptoLoaded extends CryptoState {
  final List<Crypto> cryptos;
  CryptoLoaded(this.cryptos);
}

class CryptoError extends CryptoState {
  final String message;
  CryptoError(this.message);
}
class FormSubmitting extends CryptoState {}
class FormSubmittedSuccess extends CryptoState {}
class FormSubmittedFailure extends CryptoState {
  final String error;

  FormSubmittedFailure({required this.error});

  @override
  List<Object> get props => [error];
}
