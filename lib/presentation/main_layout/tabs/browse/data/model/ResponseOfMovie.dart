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

  MovieDM({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.language,
    required this.smallCoverImage,
    required this.genres,
    required this.mediumCoverImage,
    required this.largeCoverImage
  });

  factory MovieDM.fromJson(Map<String, dynamic> json) {
    return MovieDM(
      largeCoverImage: json['large_cover_image'],
      mediumCoverImage: json['medium_cover_image'],
      id: json['id'],
      title: json['title'],
      year: json['year'].toString(),
      rating: (json['rating'] as num).toDouble(),
      language: json['language'],
      smallCoverImage: json['small_cover_image'],
      genres: List<String>.from(json['genres'] ?? []),
    );
  }
}
