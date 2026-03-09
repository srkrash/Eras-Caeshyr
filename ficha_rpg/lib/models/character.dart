class Character {
  Map<String, dynamic> data;

  Character({Map<String, dynamic>? data}) : data = data ?? {};

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(data: Map<String, dynamic>.from(json));
  }

  Map<String, dynamic> toJson() {
    return data;
  }
}
