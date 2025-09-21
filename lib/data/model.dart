class Model {
  final String city;
  final double temperature;
  final String condition;
  final String iconUrl;

  Model({
    required this.city,
    required this.temperature,
    required this.condition,
    required this.iconUrl,
  });

  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      city: json["location"]["name"],
      temperature: (json["current"]["temp_c"] as num).toDouble(),
      condition: json["current"]["condition"]["text"],
      iconUrl: "https:${json["current"]["condition"]["icon"]}",
    );
  }
}
