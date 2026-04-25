class User {
  final int id;
  final String username;
  final String email;
  final String role;

  User({required this.id, required this.username, required this.email, required this.role});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      role: json['role'] ?? 'user',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'email': email,
        'role': role,
      };
}

class Stop {
  final int id;
  final String name;
  final double lat;
  final double lng;
  final bool isAccessible;
  final int? stopOrder;

  Stop({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.isAccessible,
    this.stopOrder,
  });

  factory Stop.fromJson(Map<String, dynamic> json) {
    return Stop(
      id: json['id'],
      name: json['name'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      isAccessible: json['isAccessible'] == 1 || json['isAccessible'] == true,
      stopOrder: json['stop_order'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'lat': lat,
        'lng': lng,
        'isAccessible': isAccessible ? 1 : 0,
        if (stopOrder != null) 'stop_order': stopOrder,
      };
}

class RouteModel {
  final int id;
  final String routeNumber;
  final String type;
  final String description;
  final List<Stop> stops;

  RouteModel({
    required this.id,
    required this.routeNumber,
    required this.type,
    required this.description,
    this.stops = const [],
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      id: json['id'],
      routeNumber: json['routeNumber'],
      type: json['type'],
      description: json['description'],
      stops: json['stops'] != null
          ? (json['stops'] as List).map((s) => Stop.fromJson(s)).toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'routeNumber': routeNumber,
        'type': type,
        'description': description,
        'stops': stops.map((s) => s.toJson()).toList(),
      };
}

class Schedule {
  final int id;
  final int routeId;
  final String departureTime;
  final String dayType;

  Schedule({required this.id, required this.routeId, required this.departureTime, required this.dayType});

  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      id: json['id'],
      routeId: json['route_id'],
      departureTime: json['departureTime'],
      dayType: json['dayType'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'route_id': routeId,
        'departureTime': departureTime,
        'dayType': dayType,
      };
}

class Review {
  final int id;
  final int? userId;
  final int routeId;
  final int rating;
  final String? comment;
  final String createdAt;

  Review({
    required this.id,
    this.userId,
    required this.routeId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      userId: json['user_id'],
      routeId: json['route_id'],
      rating: json['rating'],
      comment: json['comment'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'route_id': routeId,
        'rating': rating,
        'comment': comment,
        'createdAt': createdAt,
      };
}
