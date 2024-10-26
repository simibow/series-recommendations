class UserRegistration {
  String username;
  String email;
  String password;
  String? displayName; // the user's displayed name
  List<String> favoriteGenres;
  List<String> streamingPlatforms;

  UserRegistration({
    required this.username,
    required this.email,
    required this.password,
    this.displayName,
    this.favoriteGenres = const [], // init the favorite genres and streaming platforms as empty lists
    this.streamingPlatforms = const []
  });
}