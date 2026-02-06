import 'package:crypto_tracker/model/cryptoModel.dart';
import 'package:crypto_tracker/service/cryptoApi_service.dart';
import 'package:crypto_tracker/service/form_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'crypto_event.dart';
import 'crypto_state.dart';

class CryptoBloc extends Bloc<CryptoEvent, CryptoState> {
  final CryptoRepository repository;
  List<Crypto> _allCryptos = [];

  CryptoBloc(this.repository) : super(CryptoInitial()) {
    on<FetchCryptoData>(_onFetchCryptoData);
    on<FetchTopPerformingCoins>(_onFetchTopPerformingCoins);
    on<FetchHighLowVolatilityCoins>(_onFetchHighLowVolatilityCoins);
    on<FetchATHATLCoins>(_onFetchATHATLCoins);
    on<FetchMarketCapCoins>(_onFetchMarketCapCoins);
    on<SubmissionForm>(_onSubmissionForm);
  }

  // Fetch all coins
  Future<void> _onFetchCryptoData(
      FetchCryptoData event, Emitter<CryptoState> emit) async {
    emit(CryptoLoading());
    try {
      _allCryptos = await repository.fetchCryptos();
      emit(CryptoLoaded(_allCryptos));
    } catch (e) {
      emit(CryptoError("Failed to fetch data"));
    }
  }

  // Top Performing Coins (Sorted by Market Cap Rank)
  void _onFetchTopPerformingCoins(
      FetchTopPerformingCoins event, Emitter<CryptoState> emit) {
    if (_allCryptos.isEmpty) return;
    final topCoins = List<Crypto>.from(_allCryptos)
      ..sort((a, b) => a.marketCapRank.compareTo(b.marketCapRank));
    emit(CryptoLoaded(topCoins));
  }

  // High & Low Volatility Coins (Based on price difference in 24h)
  void _onFetchHighLowVolatilityCoins(
      FetchHighLowVolatilityCoins event, Emitter<CryptoState> emit) {
    if (_allCryptos.isEmpty) return;

    final highVolatility = _allCryptos
        .where((coin) => (coin.high24h - coin.low24h) / coin.price > 0.1)
        .toList();

    final stableCoins = _allCryptos
        .where((coin) => (coin.high24h - coin.low24h) / coin.price <= 0.01)
        .toList();

    emit(CryptoLoaded([...highVolatility, ...stableCoins]));
  }

  // All-Time High & Low Leaders (Near ATH or ATL)
  void _onFetchATHATLCoins(FetchATHATLCoins event, Emitter<CryptoState> emit) {
    if (_allCryptos.isEmpty) return;

    final nearATH = _allCryptos
        .where((coin) => coin.athChangePercentage.abs() < 10)
        .toList();

    final nearATL = _allCryptos
        .where((coin) => coin.atlChangePercentage.abs() < 10)
        .toList();

    emit(CryptoLoaded([...nearATH, ...nearATL]));
  }

  // Market Cap Categorization (Large, Mid, Small)
  void _onFetchMarketCapCoins(
      FetchMarketCapCoins event, Emitter<CryptoState> emit) {
    if (_allCryptos.isEmpty) return;

    final largeCap =
        _allCryptos.where((coin) => coin.marketCap > 10e9).toList();
    final midCap = _allCryptos
        .where((coin) => coin.marketCap > 1e9 && coin.marketCap <= 10e9)
        .toList();
    final smallCap =
        _allCryptos.where((coin) => coin.marketCap <= 1e9).toList();

    emit(CryptoLoaded([...largeCap, ...midCap, ...smallCap]));
  }

  Future<void> _onSubmissionForm(
      SubmissionForm event, Emitter<CryptoState> emit) async {
    emit(FormSubmitting());
    try {
      bool success = await FormService.submitForm(
        name: event.name,
        email: event.email,
        message: event.message,
      );
      if (success) {
        emit(FormSubmittedSuccess());
      } else {
        emit(FormSubmittedFailure(error: "Failed to submit form"));
      }
    } catch (e) {
      emit(FormSubmittedFailure(error: e.toString()));
    }
  }
}
