import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/repositories/quote_repository.dart';
import 'quote_event.dart';
import 'quote_state.dart';

class QuoteBloc extends Bloc<QuoteEvent, QuoteState> {
  final QuoteRepository repository;

  QuoteBloc(this.repository) : super(QuoteInitial()) {
    on<FetchQuotesEvent>(_onFetchQuotes);
  }

  Future<void> _onFetchQuotes(
      FetchQuotesEvent event,
      Emitter<QuoteState> emit,
      ) async {
    emit(QuoteLoading());

    try {
      final quotes =
      await repository.getTop10QuotesSortedByAuthor();
      emit(QuoteLoaded(quotes));
    } catch (e) {
      emit(QuoteError(e.toString()));
    }
  }
}
