class Prophet {
  final String id;
  final String name;
  final String title;
  final String brief;
  final String iconName;

  Prophet({
    required this.id,
    required this.name,
    required this.title,
    required this.brief,
    required this.iconName,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'title': title,
        'brief': brief,
        'iconName': iconName,
      };

  factory Prophet.fromJson(Map<String, dynamic> json) => Prophet(
        id: json['id'],
        name: json['name'],
        title: json['title'],
        brief: json['brief'],
        iconName: json['iconName'],
      );
}
