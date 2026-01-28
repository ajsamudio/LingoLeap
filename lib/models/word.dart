class Word {
  final int id;
  final int tier;
  final String en;
  final String esPrimary;
  final String esSynonym;
  final List<String> distractors;

  Word({
    required this.id,
    required this.tier,
    required this.en,
    required this.esPrimary,
    required this.esSynonym,
    required this.distractors,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      id: json['id'],
      tier: json['tier'],
      en: json['en'],
      esPrimary: json['es_primary'],
      esSynonym: json['es_synonym'],
      distractors: List<String>.from(json['distractors']),
    );
  }
}
