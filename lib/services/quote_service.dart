import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';


class QuoteService {
  static final Uri _endpoint = Uri.parse('https://dummyjson.com/quotes/random');
  Future<Quote> fetchRandomQuote() async {
    try {
      final response =
          await http.get(_endpoint).timeout(const Duration(seconds: 8));

      if (response.statusCode != 200) {
        return Quote.fallback;
      }

      final Map<String, dynamic> data = jsonDecode(response.body);

      return Quote(
        text: data['quote'] ?? Quote.fallback.text,
        author: data['author'] ?? Quote.fallback.author,
      );
    } catch (e) {
      print(e);
      return Quote.fallback;
    }
  }
}
