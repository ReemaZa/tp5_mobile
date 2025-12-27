import '../../../core/models/quote_model.dart';

abstract class QuoteState {}

class QuoteInitial extends QuoteState {}

class QuoteLoading extends QuoteState {}

class QuoteLoaded extends QuoteState {
  final List<Quote> quotes;

  QuoteLoaded(this.quotes);
}

class QuoteError extends QuoteState {
  final String message;

  QuoteError(this.message);
}
