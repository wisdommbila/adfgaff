import 'dart:convert';

import 'package:api/api.dart';
import 'package:api/models/home/post/file_post_model.dart';
import 'package:api/models/home/post/post_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../configs/configs.dart';
import '../models/home/post/job_post_model.dart';

class HomeApi {
  // New method with progress tracking
  Future<PostResponse> createPostWithProgress(
    String token,
    Map<String, dynamic> data, {
    Function(double progress)? onProgress,
  }) async {
    try {
      // Step 1: Create the post (20% progress)
      onProgress?.call(0.2);

      print("TEST PAYLOAD => ${data}");

      final response = await dio.post(
        '/feeds/post/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data['postData'],
      );

      // Step 2: Post created, now upload files (40% progress)
      onProgress?.call(0.4);

      if (data['files'] != null && (data['files'] as List).isNotEmpty) {
        // Create FormData with progress tracking
        FormData formData = FormData.fromMap({
          'files': data['files'],
        });

        final filesResponse = await dio.post(
          '/feeds/post/${response.data['data']['post']['id']}/file/',
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ),
          data: formData,
          onSendProgress: (int sent, int total) {
            if (total > 0) {
              // Map file upload progress to 40%-100% range
              double uploadProgress = (sent / total);
              double totalProgress = 0.4 + (uploadProgress * 0.6);
              onProgress?.call(totalProgress);
            }
          },
        );
      } else {
        // No files to upload, complete immediately
        onProgress?.call(1.0);
      }

      debugPrint('Yeah i have created the post with progress tracking');
      PostResponse post = PostResponse(
        message: response.data['message'],
        status: response.data['status'],
        post: null,
      );
      debugPrint('Yeah i have parsed and formatted the post');
      return post;
    } on DioException catch (e, trace) {
      debugPrint("createPostWithProgress dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("createPostWithProgress: $e");
      debugPrint("createPostWithProgress: $trace");
      rethrow;
    }
  }

  // Keep the original createPost method for backward compatibility
  Future<PostResponse> createPost(
    String token,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.post(
        '/feeds/post/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data['postData'],
      );
      final filesResponse = await dio.post(
        '/feeds/post/${response.data['data']['post']['id']}/file/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: FormData.fromMap({
          'files': data['files'],
        }),
      );
      debugPrint('Yeah i have created the post');
      PostResponse post = PostResponse(
        message: response.data['message'],
        status: response.data['status'],
        post: null,
      );
      debugPrint('Yeah i have parsed and formatted the post');
      return post;
    } on DioException catch (e, trace) {
      debugPrint("createPost dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("createPost: $e");
      debugPrint("createPost: $trace");
      rethrow;
    }
  }

  // All your existing methods remain the same
  Future<List> getHomeFeeds(String token,
      [String? filter, int? page = 1]) async {
    List feeds = [];
    List posts = [];
    List<Music> musics = [];
    List musicList = [];

    try {
      String url = filter != null
          ? '/feeds/post/?filter=$filter'
          : '/feeds/post/?page=${page}&page_size=20';
      final postResponse = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      print("Homefeed url: $url");
      // debugPrint(
      //     "***PostResponse.data: ${postResponse.data['results'][filter != null ? 'post' : 'posts'][1]}");
      List postList =
          postResponse.data['results'][filter != null ? 'post' : 'posts'];
      if (filter == null) {
        final musicResponse = await dio.get(
          '/stereo/songs/trending/',
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ),
        );
        musicList = musicResponse.data['data'];
      }
      posts = postList.map((e) {
        if (filter != null) {
          return FilePostModel.fromJson(e);
        }
        return PostModel.fromJson(e);
      }).toList();
      feeds.addAll(posts);
      if (filter == null) {
        musics = musicList.map((e) => Music.fromJson(e)).toList();
        if (feeds.isNotEmpty) {
          feeds.insertAll((feeds.length / 3).ceil(), musics);
        } else {
          feeds.addAll(musics);
        }
      }
      return feeds;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getPaginatedFeedsByUrl(String nextUrl) async {
    try {
      final response = await dio.get(nextUrl);
      return {
        'results': response.data['results'] ?? [],
        'next': response.data['next'],
        'previous': response.data['previous'],
        'count': response.data['count'],
      };
    } on DioException catch (e, trace) {
      debugPrint("**getPaginatedFeedsByUrl dio error: ${e.response?.data}");
      debugPrint("**trace: $trace");
      throw error(e);
    } catch (e, trace) {
      debugPrint("getPaginatedFeedsByUrl error: $e");
      debugPrint("trace: $trace");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> fetchHomeFeeds(String token,
      [String? page]) async {
    final headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };

    String url = page != null ? '/feeds/post/?page=$page' : '/feeds/post/';

    final response = await dio.get(
      url,
      options: Options(headers: headers),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.data);

      print(response);
      final data = json['data'];
      final List<FilePostModel> feeds = (data['feeds'] as List)
          .map((item) => FilePostModel.fromJson(item))
          .toList();

      final String? nextPageUrl = data['next_page_url'];

      return {
        'feeds': feeds,
        'nextUrl': nextPageUrl,
      };
    } else {
      throw Exception('Failed to fetch feeds: ${response.statusCode}');
    }
  }

  Future<PostResponse> editPost(
    String token,
    String postId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.put(
        '/feeds/post/$postId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      debugPrint('Yeah i have edited the post');
      PostResponse post = PostResponse(
        message: response.data['message'],
        status: response.data['status'],
        post: null,
      );
      debugPrint('Yeah i have parsed and formatted the post');
      return post;
    } on DioException catch (e, trace) {
      debugPrint("editPost dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("editPost: $e");
      debugPrint("editPost: $trace");
      rethrow;
    }
  }

  Future<PostResponse> deletePost(String token, String postId) async {
    try {
      final response = await dio.delete(
        '/feeds/post/$postId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      PostResponse post = PostResponse(
        message: response.data['message'],
        status: response.data['status'],
        post: null,
      );
      debugPrint(
          '***Yeah i have deleted the post: ${post.message}, ${post.status}');
      return post;
    } on DioException catch (e, trace) {
      debugPrint("deletePost dio: trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("deletePost : $e");
      debugPrint("deletePost: $trace");
      rethrow;
    }
  }

  Future<JobPostResponse> getJobPosts(String token) async {
    try {
      final postResponse = await dio.get(
        '/feeds/job/post',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return JobPostResponse.fromJson(postResponse.data);
    } on DioException catch (e, trace) {
      debugPrint("getJobPosts dio: ${e.response?.data.runtimeType}");
      debugPrint("getJobPosts dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getJobPosts: $e");
      debugPrint("getJobPosts: $trace");
      rethrow;
    }
  }

  Future<String> applyToJob(String token, String jobId) async {
    try {
      final postResponse = await dio.post(
        '/feeds/job/post/$jobId/apply',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint('My Response applyToJob: ${postResponse.data.toString()}');
      return postResponse.data['message'];
    } on DioException catch (e, trace) {
      debugPrint("applyToJob dio: ${e.response?.data}");
      debugPrint("applyToJob dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("applyToJob: $e");
      debugPrint("applyToJob: $trace");
      rethrow;
    }
  }

  Future<PostResponse> createRePost(
    String token,
    String postId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.post(
        '/feeds/post/$postId/repost/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      PostResponse post = PostResponse(
        message: response.data['message'],
        status: response.data['status'],
        post: null,
      );
      return post;
    } on DioException catch (e, trace) {
      debugPrint("createRePost dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("createRePost: $e");
      debugPrint("createRePost: $trace");
      rethrow;
    }
  }

  Future<bool> updateDeviceToken(
    String token,
    Map<String, dynamic> data,
  ) async {
    try {
      print(token);
      print("SAGE");
      print(data);
      var response = await dio.post(
        '/auth/device-token/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );

      print(response);
      return true;
    } on DioException catch (e, trace) {
      debugPrint("updateToken dio: ${e.response}");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("updateToken: $e");
      debugPrint("updateToken: $trace");
      rethrow;
    }
  }

  Future<PostResponse> reportPost(
    String token,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.post(
        '/feeds/report/issues-list/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      PostResponse post = PostResponse(
        message: response.data['message'],
        status: response.data['status'],
        post: null,
      );
      return post;
    } on DioException catch (e, trace) {
      debugPrint("reportPost dio: $e");
      debugPrint("reportPost dio trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("reportPost: $e");
      debugPrint("reportPost: $trace");
      rethrow;
    }
  }

  Future promotePost(
    String token,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.post(
        '/feeds/post/promote/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return response.data;
    } on DioException catch (e, trace) {
      debugPrint("reportPost dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("reportPost: $e");
      debugPrint("reportPost: $trace");
      rethrow;
    }
  }

  Future<PostResponse> savePost(
    String token,
    String postId,
  ) async {
    try {
      final response = await dio.post(
        '/feeds/post/$postId/save/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      PostResponse post = PostResponse(
        message: response.data['message'],
        status: response.data['status'],
        post: null,
      );
      return post;
    } on DioException catch (e, trace) {
      debugPrint("savePost dio: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("savePost: $e");
      debugPrint("savePost: $trace");
      rethrow;
    }
  }

  Future<List<PostModel>> getUserPosts(String token, [String? filter]) async {
    final url = filter != null
        ? '/feeds/user/posts/?filter=$filter'
        : '/feeds/user/posts/';
    try {
      final response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final data = filter != null
          ? response.data['data']
          : response.data['data']['posts'];
      List<PostModel> posts = List.generate(
        data.length,
        (index) => PostModel.fromJson(
          data[index],
        ),
      );
      return posts;
    } on DioException catch (e, trace) {
      debugPrint("getUserPosts: ${e.response?.data}");
      debugPrint("getUserPosts Dio trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getUserPosts: $e");
      debugPrint("getUserPosts trace:$trace");
      rethrow;
    }
  }

  Future<String> getLatestPostCount(String token, String postID) async {
    final url = '/feeds/post/${postID}/latest/';

    try {
      final response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final data = response.data['message'];

      return data;
    } on DioException catch (e, trace) {
      debugPrint("getUserPosts: ${e.response?.data}");
      debugPrint("getUserPosts Dio trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getUserPosts: $e");
      debugPrint("getUserPosts trace:$trace");
      rethrow;
    }
  }

  Future<List<PostModel>> getAUserPosts(String token, String profileId,
      [String? filter]) async {
    final url = filter != null
        ? '/feeds/users/$profileId/posts/?filter=$filter'
        : '/feeds/users/$profileId/posts/';
    try {
      print(profileId);
      final response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      print(response);
      print("UPDATE ==>");
      final data = filter != null
          ? response.data['data']
          : response.data['data']['posts'];
      List<PostModel> posts = List.generate(
        data.length,
        (index) => PostModel.fromJson(
          data[index],
        ),
      );
      return posts;
    } on DioException catch (e, trace) {
      debugPrint("getAUserPosts dio: ${e.response?.data}");
      debugPrint("getAUserPosts dio trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getAUserPosts: $e");
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Comments> getPostComments(String token, String postId) async {
    try {
      final response = await dio.get(
        '/feeds/post/$postId/comments/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      Comments comments = Comments(
        message: response.data['message'],
        status: response.data['status'],
        comments: List.generate(
          response.data['data']['comments'].length,
          (index) => Comment.fromJson(
            response.data['data']['comments'][index],
          ),
        ),
      );
      return comments;
    } on DioException catch (e, trace) {
      debugPrint("getPostComments: ${e.response?.data.runtimeType}");
      debugPrint("getPostComments dio trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getPostComments e: $e");
      debugPrint("getPostComments trace: $trace");
      rethrow;
    }
  }

  Future<CommentResponse> addComment(
      String token, String postId, FormData data) async {
    try {
      final response = await dio.post(
        '/feeds/post/$postId/comments/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return CommentResponse(
        status: response.data['status'],
        message: response.data['message'],
        comment: Comment.fromJson(response.data['data']['comment']),
      );
    } on DioException catch (e, trace) {
      debugPrint("addComment dio e ${e.response?.data}");
      debugPrint("addComment dio trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Reactions> getTotalReaction(String token, String postId) async {
    debugPrint(postId);
    try {
      final response = await dio.get(
        '/feeds/post/$postId/reactions/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return Reactions.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint("getTotalReaction e: ${e.response?.data.runtimeType}");
      debugPrint("getTotalReaction: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getTotalReaction: $e");
      debugPrint("getTotalReaction: $trace");
      rethrow;
    }
  }

  Future<ReactionResponse> addReaction(
      String token, String postId, Map<String, dynamic> data) async {
    try {
      final response = await dio.post(
        '/feeds/post/$postId/reactions/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return ReactionResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint("getTotalReaction dio ${e.response?.data.runtimeType}");
      debugPrint("getTotalReaction $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getTotalReaction $e");
      debugPrint("getTotalReaction $trace");
      rethrow;
    }
  }

  Future<ReactionResponse> addCommentReaction(
      String token, String postId, Map<String, dynamic> data) async {
    try {
      final response = await dio.post(
        '/feeds/post/$postId/reactions/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return ReactionResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint("addCommentReaction ${e.response?.data.runtimeType}");
      debugPrint("addCommentReaction: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("addCommentReaction $e");
      debugPrint("addCommentReaction: $trace");
      rethrow;
    }
  }

  Future<ReactionResponse> removeReaction(
      String token, String postId, Map<String, dynamic> data) async {
    try {
      final response = await dio.delete(
        '/feeds/post/$postId/reactions/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return ReactionResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint("addCommentReaction: ${e.response?.data.runtimeType}");
      debugPrint("addCommentReaction: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("addCommentReaction:$e");
      debugPrint("addCommentReaction: $trace");
      rethrow;
    }
  }
}
