class MovieShallowDataModel {
  final int id;
  final String url;
  final String title;
  final int year;
  final double rating;
  final int runTime;
  final List<String> genres;
  final String coverImage;

  MovieShallowDataModel({
    required this.id,
    required this.url,
    required this.title,
    required this.year,
    required this.rating,
    required this.runTime,
    required this.genres,
    required this.coverImage,
  });
  
}
