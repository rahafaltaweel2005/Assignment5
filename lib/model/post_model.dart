class PostModel {
  final String prpfilePicture;
  final String UserName;
  final String location;
  final List<String> postURL;
  final String description;


  PostModel({
    required this.prpfilePicture,
    required this.UserName,
    this.location="",
    required this.postURL,
    this.description="",
  });
}
