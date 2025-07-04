class MovieDM {
  final int id;
  final String title;
  final String year;
  final double rating;
  final String language;
  final String smallCoverImage;
  final List<String> genres;
  final String mediumCoverImage;
  final String largeCoverImage;
  final String descriptionIntro;

  MovieDM({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.language,
    required this.smallCoverImage,
    required this.genres,
    required this.mediumCoverImage,
    required this.largeCoverImage,
    required this.descriptionIntro
  });

  factory MovieDM.fromJson(Map<String, dynamic> json) {
    return MovieDM(
      id:
          json['id'] is int
              ? json['id']
              : int.tryParse(json['id'].toString()) ?? 0,

      title: json['title'],
      year: json['year'].toString(),
      rating: (json['rating'] as num).toDouble(),
      language: json['language'],
      smallCoverImage: json['small_cover_image'],
      genres: List<String>.from(json['genres'] ?? []),
      mediumCoverImage: json['medium_cover_image'],
      largeCoverImage: json['large_cover_image'],
      descriptionIntro: json['description_intro'] ?? "",
    );
  }
}
