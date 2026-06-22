class Quote {
  final String text;
  final String author;

  const Quote({required this.text, required this.author});


  factory Quote.fromZenQuotes(Map<String, dynamic> json) => Quote(
        text: (json['q'] as String).trim(),
        author: (json['a'] as String).trim(),
      );


  static const fallback = Quote(
    text: 'The secret of getting ahead is getting started.',
    author: 'Mark Twain',
  );
}
