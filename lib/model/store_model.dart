class StoreModel {
  final String userName;
  final String ImageURL;
  final bool live;

  StoreModel({
    required this.userName,
    required this.ImageURL,
    this.live = false,
  });
}
