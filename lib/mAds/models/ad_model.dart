class AdCampaign {
  final String id;
  final String title;
  final String description;
  final String thumbnail;
  final int impressions;
  final int clicks;
  final String link;
  final String category;
  final int days;
  final int daysElapsed;
  final int budget;
  final int range;
  final bool isActive;
  final String location;
  final DateTime createdAt;

  AdCampaign({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.impressions,
    required this.clicks,
    required this.link,
    required this.category,
    required this.days,
    required this.daysElapsed,
    required this.budget,
    required this.range,
    required this.isActive,
    required this.location,
    required this.createdAt,
  });

  factory AdCampaign.fromJson(Map<String, dynamic> json) {
    return AdCampaign(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnail: json['thumbnail'] as String,
      impressions: json['impressions'] as int,
      clicks: json['clicks'] as int,
      link: json['link'] as String,
      category: json['category'] as String,
      days: json['days'] as int,
      daysElapsed: json['days_elapsed'] as int,
      budget: json['budget'] as int,
      range: json['range'] as int,
      isActive: json['is_active'] as bool,
      location: json['location'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnail': thumbnail,
      'impressions': impressions,
      'clicks': clicks,
      'link': link,
      'category': category,
      'days': days,
      'days_elapsed': daysElapsed,
      'budget': budget,
      'range': range,
      'is_active': isActive,
      'location': location,
      'created_at': createdAt.toIso8601String(),
    };
  }

  AdCampaign initial() {
    return AdCampaign(
      id: '',
      title: '',
      description: '',
      thumbnail: '',
      impressions: 0,
      clicks: 0,
      link: '',
      category: '',
      days: 0,
      daysElapsed: 0,
      budget: 0,
      range: 0,
      isActive: false,
      location: '',
      createdAt: DateTime.now(),
    );
  }
}

class adUserView {
  final String id;
  final String thumbnail;
  final String link;
  final String category;
  final double distance;
  final DateTime createdAt;

  adUserView({
    required this.id,
    required this.thumbnail,
    required this.link,
    required this.category,
    required this.distance,
    required this.createdAt,
  });

  factory adUserView.fromJson(Map<String, dynamic> json) {
    return adUserView(
      id: json['id'] as String,
      thumbnail: json['thumbnail'] as String,
      link: json['link'] as String,
      category: json['category'] as String,
      distance: json['distance'] as double,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
