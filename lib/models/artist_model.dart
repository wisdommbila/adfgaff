// To parse this JSON data, do
//
//     final artist = artistFromMap(jsonString);

import 'dart:convert';

Artist artistFromMap(String str) => Artist.fromMap(json.decode(str));

String artistToMap(Artist data) => json.encode(data.toMap());

class Artist {
  int? id;
  String? artistName;
  String? about;
  dynamic brandImage;
  DateTime? createdAt;
  DateTime? updatedAt;
  Profile? profile;
  int? totalPlays;
  int? totalLikes;
  int? totalDownloads;

  Artist({
    this.id,
    this.artistName,
    this.about,
    this.brandImage,
    this.createdAt,
    this.updatedAt,
    this.profile,
    this.totalPlays,
    this.totalLikes,
    this.totalDownloads,
  });

  factory Artist.fromMap(Map<String, dynamic> json) => Artist(
        id: json["id"],
        artistName: json["artist_name"],
        about: json["about"],
        brandImage: json["brand_image"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        profile:
            json["profile"] == null ? null : Profile.fromMap(json["profile"]),
        totalPlays: json["total_plays"],
        totalLikes: json["total_likes"],
        totalDownloads: json["total_downloads"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "artist_name": artistName,
        "about": about,
        "brand_image": brandImage,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "profile": profile?.toMap(),
        "total_plays": totalPlays,
        "total_likes": totalLikes,
        "total_downloads": totalDownloads,
      };
}

class Profile {
  int? id;
  dynamic bio;
  dynamic occupation;
  dynamic dateOfBirth;
  dynamic phoneNumber;
  dynamic gender;
  dynamic religion;
  dynamic coverImage;
  dynamic profilePicture;
  bool? isFlagged;
  bool? isVerified;
  DateTime? updatedAt;
  User? user;
  Location? location;
  int? sticker;
  int? sticking;
  Address? address;
  List<dynamic>? stickers;
  List<dynamic>? stickings;

  Profile({
    this.id,
    this.bio,
    this.occupation,
    this.dateOfBirth,
    this.phoneNumber,
    this.gender,
    this.religion,
    this.coverImage,
    this.profilePicture,
    this.isFlagged,
    this.isVerified,
    this.updatedAt,
    this.user,
    this.location,
    this.sticker,
    this.sticking,
    this.address,
    this.stickers,
    this.stickings,
  });

  factory Profile.fromMap(Map<String, dynamic> json) => Profile(
        id: json["id"],
        bio: json["bio"],
        occupation: json["occupation"],
        dateOfBirth: json["date_of_birth"],
        phoneNumber: json["phone_number"],
        gender: json["gender"],
        religion: json["religion"],
        coverImage: json["cover_image"],
        profilePicture: json["profile_picture"],
        isFlagged: json["is_flagged"],
        isVerified: json["is_verified"],
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        user: json["user"] == null ? null : User.fromMap(json["user"]),
        location: json["location"] == null
            ? null
            : Location.fromMap(json["location"]),
        sticker: json["sticker"],
        sticking: json["sticking"],
        address:
            json["address"] == null ? null : Address.fromMap(json["address"]),
        stickers: json["stickers"] == null
            ? []
            : List<dynamic>.from(json["stickers"]!.map((x) => x)),
        stickings: json["stickings"] == null
            ? []
            : List<dynamic>.from(json["stickings"]!.map((x) => x)),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "bio": bio,
        "occupation": occupation,
        "date_of_birth": dateOfBirth,
        "phone_number": phoneNumber,
        "gender": gender,
        "religion": religion,
        "cover_image": coverImage,
        "profile_picture": profilePicture,
        "is_flagged": isFlagged,
        "is_verified": isVerified,
        "updated_at": updatedAt?.toIso8601String(),
        "user": user?.toMap(),
        "location": location?.toMap(),
        "sticker": sticker,
        "sticking": sticking,
        "address": address?.toMap(),
        "stickers":
            stickers == null ? [] : List<dynamic>.from(stickers!.map((x) => x)),
        "stickings": stickings == null
            ? []
            : List<dynamic>.from(stickings!.map((x) => x)),
      };
}

class Address {
  int? id;
  String? country;
  dynamic state;
  dynamic city;
  dynamic streetAddress;
  dynamic zipCode;
  DateTime? createdAt;
  DateTime? updatedAt;

  Address({
    this.id,
    this.country,
    this.state,
    this.city,
    this.streetAddress,
    this.zipCode,
    this.createdAt,
    this.updatedAt,
  });

  factory Address.fromMap(Map<String, dynamic> json) => Address(
        id: json["id"],
        country: json["country"],
        state: json["state"],
        city: json["city"],
        streetAddress: json["street_address"],
        zipCode: json["zip_code"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "country": country,
        "state": state,
        "city": city,
        "street_address": streetAddress,
        "zip_code": zipCode,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Location {
  String? longitude;
  String? latitude;
  dynamic timestamp;

  Location({
    this.longitude,
    this.latitude,
    this.timestamp,
  });

  factory Location.fromMap(Map<String, dynamic> json) => Location(
        longitude: json["longitude"],
        latitude: json["latitude"],
        timestamp: json["timestamp"],
      );

  Map<String, dynamic> toMap() => {
        "longitude": longitude,
        "latitude": latitude,
        "timestamp": timestamp,
      };
}

class User {
  int? id;
  dynamic firstName;
  dynamic lastName;
  String? username;
  String? email;
  bool? isVerified;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.username,
    this.email,
    this.isVerified,
  });

  factory User.fromMap(Map<String, dynamic> json) => User(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        username: json["username"],
        email: json["email"],
        isVerified: json["is_verified"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "username": username,
        "email": email,
        "is_verified": isVerified,
      };
}
