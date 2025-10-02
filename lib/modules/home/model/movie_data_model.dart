class MovieShallowDataModel {
  final int id;
  final String title;
  final String rating;
  final List<String> genres;
  final String coverImage;

  MovieShallowDataModel({
    required this.id,
    required this.title,
    required this.rating,
    required this.genres,
    required this.coverImage,
  });


  factory MovieShallowDataModel.fromMap(Map<String, dynamic> map) {
    return MovieShallowDataModel(
      id: map['id'] as int,
      title: map['title'] as String,
      rating: map['rating'].toString(),
      genres: (map['genres'] as List<dynamic>).map((e) => e.toString()).toList(),
      coverImage: map['large_cover_image'] as String,
    );
  }
}
