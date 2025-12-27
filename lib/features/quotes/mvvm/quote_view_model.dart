import 'package:flutter/material.dart';

import '../../../core/models/quote_model.dart';
import '../../../core/repositories/quote_repository.dart';

class QuoteViewModel extends ChangeNotifier {
  final QuoteRepository repository;

  QuoteViewModel(this.repository);

  List<Quote> _quotes = [];
  bool _isLoading = false;
  String? _error;

  List<Quote> get quotes => _quotes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchQuotes() async {
    _isLoading = true;
    notifyListeners();

    try {
      _quotes = await repository.getTop10QuotesSortedByAuthor();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
