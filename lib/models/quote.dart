/// A single quote with its text and author.
class Quote {
  final String text;
  final String author;

  const Quote({required this.text, required this.author});

  /// Parses the ZenQuotes API response format: [{"q":"...","a":"..."}]
  factory Quote.fromZenQuotes(Map<String, dynamic> json) => Quote(
        text: (json['q'] as String).trim(),
        author: (json['a'] as String).trim(),
      );

  /// A safe fallback shown when the device is offline or the API fails.
  static const fallback = Quote(
    text: 'The secret of getting ahead is getting started.',
    author: 'Mark Twain',
  );
}
