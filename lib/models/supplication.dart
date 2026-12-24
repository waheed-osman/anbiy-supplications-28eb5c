class Supplication {
  final String id;
  final String prophetId;
  final String prophetName;
  final String text;
  final String source;
  final String explanation;
  bool isFavorite;

  Supplication({
    required this.id,
    required this.prophetId,
    required this.prophetName,
    required this.text,
    required this.source,
    required this.explanation,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'prophetId': prophetId,
        'prophetName': prophetName,
        'text': text,
        'source': source,
        'explanation': explanation,
        'isFavorite': isFavorite,
      };

  factory Supplication.fromJson(Map<String, dynamic> json) => Supplication(
        id: json['id'],
        prophetId: json['prophetId'],
        prophetName: json['prophetName'],
        text: json['text'],
        source: json['source'],
        explanation: json['explanation'],
        isFavorite: json['isFavorite'] ?? false,
      );
}
