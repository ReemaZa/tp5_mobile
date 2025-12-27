import '../models/quote_model.dart';
import '../services/quote_service.dart';

class QuoteRepository {
  final QuoteService service;

  QuoteRepository(this.service);

  Future<List<Quote>> getTop10QuotesSortedByAuthor() async {
    final quotes = await service.fetchQuotes();

    // Tri par auteur
    quotes.sort((a, b) => a.author.compareTo(b.author));

    // Garder seulement les 10 premières citations
    return quotes.take(10).toList();
  }
}
