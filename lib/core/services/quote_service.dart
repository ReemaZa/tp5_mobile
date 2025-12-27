import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote_model.dart';

class QuoteService {
  final String _baseUrl = 'https://zenquotes.io/api/quotes';

  Future<List<Quote>> fetchQuotes() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Quote.fromJson(e)).toList();
    } else {
      throw Exception('Erreur lors du chargement des citations');
    }
  }
}
