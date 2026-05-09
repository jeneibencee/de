import 'package:flutter_test/flutter_test.dart';
import 'package:szegedi_menetrendek/models/models.dart';

void main() {
  group('Model JSON Parsing Tests', () {
    test('1. User.fromJson parses correctly', () {
      final json = {'id': 1, 'username': 'testuser', 'email': 'test@test.com', 'role': 'admin'};
      final user = User.fromJson(json);
      expect(user.id, 1);
      expect(user.username, 'testuser');
      expect(user.role, 'admin');
    });

    test('2. User.toJson serializes correctly', () {
      final user = User(id: 2, username: 'user2', email: 'u@u.com', role: 'user');
      final json = user.toJson();
      expect(json['email'], 'u@u.com');
      expect(json['role'], 'user');
    });

    test('3. Stop.fromJson parses correctly', () {
      final json = {'id': 1, 'name': 'Klinikák', 'lat': 46.2, 'lng': 20.1, 'isAccessible': 1};
      final stop = Stop.fromJson(json);
      expect(stop.name, 'Klinikák');
      expect(stop.isAccessible, true);
    });

    test('4. Stop.toJson serializes correctly', () {
      final stop = Stop(id: 2, name: 'Dóm tér', lat: 46.2, lng: 20.1, isAccessible: false);
      final json = stop.toJson();
      expect(json['isAccessible'], 0);
    });

    test('5. RouteModel.fromJson parses correctly without stops', () {
      final json = {'id': 1, 'routeNumber': '2', 'type': 'tram', 'description': 'desc'};
      final route = RouteModel.fromJson(json);
      expect(route.routeNumber, '2');
      expect(route.stops, isEmpty);
    });

    test('6. RouteModel.fromJson parses correctly with stops', () {
      final json = {
        'id': 1, 'routeNumber': '2', 'type': 'tram', 'description': 'desc',
        'stops': [{'id': 1, 'name': 'Klinikák', 'lat': 46.2, 'lng': 20.1, 'isAccessible': 1}]
      };
      final route = RouteModel.fromJson(json);
      expect(route.stops.length, 1);
      expect(route.stops.first.name, 'Klinikák');
    });

    test('7. RouteModel.toJson serializes correctly', () {
      final route = RouteModel(id: 1, routeNumber: '8', type: 'trolley', description: 'desc');
      final json = route.toJson();
      expect(json['type'], 'trolley');
    });

    test('8. Review.fromJson parses correctly', () {
      final json = {'id': 1, 'user_id': 2, 'route_id': 3, 'rating': 5, 'comment': 'Good', 'createdAt': '2026-05-09'};
      final review = Review.fromJson(json);
      expect(review.rating, 5);
      expect(review.comment, 'Good');
    });

    test('9. Review.toJson serializes correctly', () {
      final review = Review(id: 1, routeId: 2, rating: 4, comment: 'Nice', createdAt: '2026');
      final json = review.toJson();
      expect(json['rating'], 4);
    });
    
    test('10. Schedule.fromJson and toJson', () {
      final json = {'id': 1, 'route_id': 1, 'departureTime': '08:00', 'dayType': 'workday'};
      final schedule = Schedule.fromJson(json);
      expect(schedule.departureTime, '08:00');
      
      final outJson = schedule.toJson();
      expect(outJson['dayType'], 'workday');
    });
  });
}
