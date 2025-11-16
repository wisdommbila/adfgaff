import 'dart:developer';
import 'package:dio/dio.dart';
import '../../routes/stereo_api/api_routes.dart';
import '../../screens/auth/token_manager.dart';

class StereoApiServices {
  final Dio _dio = Dio();

  // GET ALBUMS
  Future<Response?> getAlbumService() async {
    try {
      String url = "$baseUrl$getAlbumsListRoute";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // ADD ALBUMS
  Future<Response?> addAlbumService(data) async {
    try {
      String url = "$baseUrl$addAlbumRoute";
      String? token = await TokenManager().getToken();

      FormData formData = FormData.fromMap({
        "name": data["name"],
        "about": data["about"],
        "cover_image": await MultipartFile.fromFile(data["cover_image"])
      });

      var response = await _dio.post(url,
          data: formData,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // ADD TO ALBUMS
  Future<Response?> uploadSongToAlbum(data, id) async {
    try {
      String url = "$baseUrl$addAlbumRoute$id/upload-song/";
      log(url);
      String? token = await TokenManager().getToken();

      FormData formData = FormData.fromMap({
        "category_id": data["category_id"],
        "title": data["title"],
        "cover_image": await MultipartFile.fromFile(data["cover_image"]),
        "audio_file": await MultipartFile.fromFile(data["audio_file"]),
      });

      var response = await _dio.post(url,
          data: formData,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // UPDATE ALBUMS
  Future<Response?> updateAlbumService(data, id) async {
    try {
      String url = "$baseUrl$updateAlbumRoute$id";
      String? token = await TokenManager().getToken();
      var response = await _dio.patch(url,
          data: data,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // DELETE ALBUMS
  Future<Response?> deleteAlbumService(id) async {
    try {
      String url = "$baseUrl$deletAlbumRoute$id";
      String? token = await TokenManager().getToken();
      var response = await _dio.delete(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // DELETE SONG
  Future<Response?> deleteSongService(id) async {
    try {
      String url = "$baseUrl$deleteSongRoute$id/";
      log(url);
      String? token = await TokenManager().getToken();
      var response = await _dio.delete(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET RECENT ALBUMS
  Future<Response?> getRecentAlbumService() async {
    try {
      String url = "$baseUrl$getRecentAlbumsListRoute";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET RECENT UPLOAD
  Future<Response?> getRecentUploadService() async {
    try {
      String url = "$baseUrl$getRecentlyUploadedSongsRoute";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET TRENDING
  Future<Response?> getTrendingSongService() async {
    try {
      String url = "$baseUrl$getTrendingSongsRoute";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET CATEGORIES
  Future<Response?> getCategoriesService() async {
    try {
      String url = "$baseUrl$getSongCategoriesListRoute";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET SINGLE CATEGORIES
  Future<Response?> getSingleCategoriesService(id) async {
    try {
      String url = "$baseUrl$getSongCategoriesDetailRoute$id";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET TOP ALBUMS
  Future<Response?> getTopAlbumsService() async {
    try {
      String url = "$baseUrl$getTopAlbumsListRoute";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET ALBUMS DETAILS
  Future<Response?> getAlbumDetailsServices(id) async {
    try {
      String url = "$baseUrl$getAlbumsDetailRoute$id";
      String? token = await TokenManager().getToken();
      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET ARTISTS
  Future<Response?> registeArtistRoute(name, image, about) async {
    try {
      String url = "$baseUrl$registerArtistRoute";
      String? token = await TokenManager().getToken();

      FormData formData = FormData.fromMap({
        "artist_name": name,
        "about": about,
        // "brand_image": await MultipartFile.fromFile(image),
      });

      var response = await _dio.post(url,
          data: formData,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET ARTISTS
  Future<Response?> getArtistServices() async {
    try {
      String url = "$baseUrl$getArtistsRoute";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET ARTISTS
  Future<Response?> getArtistProfileService() async {
    try {
      String url = "$baseUrl$getArtistProfileRoute";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // STICK ARTIST
  Future<Response?> stickArtistService(id) async {
    try {
      String url = "$baseUrl$stickArtistRoute$id/stick/";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // UNSTICK ARTIST
  Future<Response?> unStickService(id) async {
    try {
      String url = "$baseUrl$unStickArtistRoute$id/unstick/";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // DOWNLOAD SONG
  Future<Response?> downloadSongService(id) async {
    try {
      String url = "$baseUrl$downloadSongRoute$id/download/";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // LIKE SONG
  Future<Response?> likeSongService(id) async {
    try {
      String url = "$baseUrl$likeSongRoute$id/like/";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // PLAY SONG
  Future<Response?> triggerPlayService(id) async {
    try {
      String url = "$baseUrl$triggerPlayRoute$id/play/";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // ADD SONG
  Future<Response?> addSongService(category, cover, audio, title) async {
    try {
      String url = "$baseUrl$addSongsRoute";
      String? token = await TokenManager().getToken();

      FormData formData = FormData.fromMap({
        "category_id": category,
        "cover_image": await MultipartFile.fromFile(cover),
        "audio_file": await MultipartFile.fromFile(audio),
        "title": title
      });

      var response = await _dio.post(url,
          data: formData,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // ADD EXISTING SONG
  Future<Response?> addExistingSongService(songId, albumId) async {
    try {
      String url = "$baseUrl$addExistingSong$albumId/add-existing-song/";
      String? token = await TokenManager().getToken();

      log(url);

      FormData formData = FormData.fromMap({
        "song_id": songId,
      });

      var response = await _dio.post(url,
          data: formData,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // CREATE PLAYLIST
  Future<Response?> createPlaylistService(data) async {
    try {
      String url = "$baseUrl$playlist";
      String? token = await TokenManager().getToken();

      FormData formData = FormData.fromMap({
        "name": data["name"],
        "description": data["description"],
        "cover_image": await MultipartFile.fromFile(data["cover_image"]),
      });

      var response = await _dio.post(url,
          data: formData,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // ADD SONG TO PLAYLIST
  Future<Response?> addSongToPlaylistService(id, songId) async {
    try {
      String url = "$baseUrl$playlist$id/add-song/";
      String? token = await TokenManager().getToken();

      FormData formData = FormData.fromMap({
        "song_id": songId,
      });

      var response = await _dio.post(url,
          data: formData,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET ALL PLAYLIST
  Future<Response?> getAllPlaylistService() async {
    try {
      String url = "$baseUrl$playlist";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET SONGS
  Future<Response?> getSongsService() async {
    try {
      String url = "$baseUrl$getSongListRoute";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET SONGS
  Future<Response?> getAllSongsService() async {
    try {
      String url = "$baseUrl$getAllSongsRoute";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET TRENDING
  Future<Response?> getTrendingSongs() async {
    try {
      String url = "$baseUrl$getTrendingSongsRoute";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET LIBRARY
  Future<Response?> getLibraryService() async {
    try {
      String url = "$baseUrl$getLibraryListRoute";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET DOWNLOADED SONGS
  Future<Response?> getDownloadedSongsService() async {
    try {
      String url = "$baseUrl$getDownloadedSongs";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }

  // GET RECENTLY PLAYED SONGS
  Future<Response?> getRecentlyPlayedService() async {
    try {
      String url = "$baseUrl$getRecentlyPlayed";
      String? token = await TokenManager().getToken();

      var response = await _dio.get(url,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }));
      return response;
    } catch (error) {
      if (error is DioException) {
        log("$error");
        return error.response;
      } else {
        throw Exception(error);
      }
    }
  }
}
