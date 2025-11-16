import 'dart:convert';

import 'package:collection/collection.dart';

import 'availability_day.dart';

class Availability {
  final int? id;
  final AvailabilityDay? monday;
  final AvailabilityDay? tuesday;
  final AvailabilityDay? wednesday;
  final AvailabilityDay? thursday;
  final AvailabilityDay? friday;
  final AvailabilityDay? saturday;
  final AvailabilityDay? sunday;

  const Availability({
    this.id,
    this.monday,
    this.tuesday,
    this.wednesday,
    this.thursday,
    this.friday,
    this.saturday,
    this.sunday,
  });

  @override
  String toString() {
    return 'Availability(id: $id, monday: $monday, tuesday: $tuesday, wednesday: $wednesday, thursday: $thursday, friday: $friday, saturday: $saturday, sunday: $sunday)';
  }

  factory Availability.fromMap(Map<String, dynamic> data) => Availability(
        id: data['id'] as int?,
        monday: data['monday'] == null
            ? null
            : AvailabilityDay.fromMap(data['monday'] as Map<String, dynamic>),
        tuesday: data['tuesday'] == null
            ? null
            : AvailabilityDay.fromMap(data['tuesday'] as Map<String, dynamic>),
        wednesday: data['wednesday'] == null
            ? null
            : AvailabilityDay.fromMap(
                data['wednesday'] as Map<String, dynamic>),
        thursday: data['thursday'] == null
            ? null
            : AvailabilityDay.fromMap(data['thursday'] as Map<String, dynamic>),
        friday: data['friday'] == null
            ? null
            : AvailabilityDay.fromMap(data['friday'] as Map<String, dynamic>),
        saturday: data['saturday'] == null
            ? null
            : AvailabilityDay.fromMap(data['saturday'] as Map<String, dynamic>),
        sunday: data['sunday'] == null
            ? null
            : AvailabilityDay.fromMap(data['sunday'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'monday': monday?.toMap(),
        'tuesday': tuesday?.toMap(),
        'wednesday': wednesday?.toMap(),
        'thursday': thursday?.toMap(),
        'friday': friday?.toMap(),
        'saturday': saturday?.toMap(),
        'sunday': sunday?.toMap(),
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Availability].
  factory Availability.fromJson(String data) {
    return Availability.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [Availability] to a JSON string.
  String toJson() => json.encode(toMap());

  Availability copyWith({
    int? id,
    AvailabilityDay? monday,
    AvailabilityDay? tuesday,
    AvailabilityDay? wednesday,
    AvailabilityDay? thursday,
    AvailabilityDay? friday,
    AvailabilityDay? saturday,
    AvailabilityDay? sunday,
  }) {
    return Availability(
      id: id ?? this.id,
      monday: monday ?? this.monday,
      tuesday: tuesday ?? this.tuesday,
      wednesday: wednesday ?? this.wednesday,
      thursday: thursday ?? this.thursday,
      friday: friday ?? this.friday,
      saturday: saturday ?? this.saturday,
      sunday: sunday ?? this.sunday,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! Availability) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toMap(), toMap());
  }

  @override
  int get hashCode =>
      id.hashCode ^
      monday.hashCode ^
      tuesday.hashCode ^
      wednesday.hashCode ^
      thursday.hashCode ^
      friday.hashCode ^
      saturday.hashCode ^
      sunday.hashCode;
}
