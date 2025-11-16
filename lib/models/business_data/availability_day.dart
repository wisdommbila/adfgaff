import 'dart:convert';

import 'package:collection/collection.dart';

class AvailabilityDay {
  final int? id;
  final String? openFrom;
  final String? closeAt;

  const AvailabilityDay({this.id, this.openFrom, this.closeAt});

  @override
  String toString() {
    return 'AvailabilityDay(id: $id, openFrom: $openFrom, closeAt: $closeAt)';
  }

  factory AvailabilityDay.fromMap(Map<String, dynamic> data) => AvailabilityDay(
        id: data['id'] as int?,
        openFrom: data['open_from'] as String?,
        closeAt: data['close_at'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'open_from': openFrom,
        'close_at': closeAt,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [AvailabilityDay].
  factory AvailabilityDay.fromJson(String data) {
    return AvailabilityDay.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [AvailabilityDay] to a JSON string.
  String toJson() => json.encode(toMap());

  AvailabilityDay copyWith({
    int? id,
    String? openFrom,
    String? closeAt,
  }) {
    return AvailabilityDay(
      id: id ?? this.id,
      openFrom: openFrom ?? this.openFrom,
      closeAt: closeAt ?? this.closeAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! AvailabilityDay) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toMap(), toMap());
  }

  @override
  int get hashCode => id.hashCode ^ openFrom.hashCode ^ closeAt.hashCode;
}
