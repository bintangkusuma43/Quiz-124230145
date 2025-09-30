class Game {
  final String title;
  final String developer;
  final String genre;
  final double rating;
  final String imageUrl;
  final String description;
  final String officialWebsite; // Untuk url_launcher

  Game({
    required this.title,
    required this.developer,
    required this.genre,
    required this.rating,
    required this.imageUrl,
    required this.description,
    required this.officialWebsite,
  });
}