import 'package:api/models/tickets/account_overview.dart';
import 'package:api/models/tickets/event.dart';
import 'package:api/models/tickets/event_response.dart';
import 'package:api/models/tickets/ticket_categories.dart';
import 'package:api/models/tickets/ticket_purchase_response.dart';
import 'package:api/models/tickets/tickets.dart';

import 'package:api/models/tickets/withdrawal_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import '../configs/configs.dart';
import '../exceptions/custom_exception.dart';
import '../models/connect/connect_business.dart';
import '../models/connect/connect_businesses.dart';
import '../models/connect/connect_users.dart';
import '../models/tickets/my_events.dart';
import '../models/tickets/tickets_response.dart';
import '../models/user/user_profile.dart';

class TicketApi {
  static const String path = '/event';

  // Helper method to create multipart form data
  Future<FormData> _createFormData(
      Map<String, dynamic> data,
      XFile? image,
      ) async {
    final formData = FormData();

    // Add all text fields
    data.forEach((key, value) {
      formData.fields.add(MapEntry(key, value.toString()));
    });

    // Add image file if provided
    if (image != null) {
      final bytes = await image.readAsBytes();
      final fileName = image.path.split('/').last;

      formData.files.add(
        MapEntry(
          'event_image',
          MultipartFile.fromBytes(
            bytes,
            filename: fileName,
            // contentType: MediaType('image', _getImageExtension(fileName)),
          ),
        ),
      );
    }

    return formData;
  }

  // Helper to get image extension
  String _getImageExtension(String filename) {
    final extension = filename.split('.').last.toLowerCase();
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'jpeg';
      case 'png':
        return 'png';
      case 'gif':
        return 'gif';
      case 'webp':
        return 'webp';
      default:
        return 'jpeg';
    }
  }

  Future<dynamic> createEventWithImage(
      String token,
      Map<String, dynamic> data,
      XFile? image,
      ) async {
    try {
      print("KEY");
      final formData = await _createFormData(data, image);
      print("KEY");
      final response = await dio.post(
        '/event/create-event/',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );
      print("KEY");
      print(response);

      return response.data;
    }  on DioException catch (e, trace) {
      debugPrint(e.response!.data.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<dynamic> updateEventWithImage(
      String token,
      String ticketId,
      Map<String, dynamic> data,
      XFile? image,
      ) async {
    try {
      final formData = await _createFormData(data, image);

      final response = await dio.put(
        '/events/$ticketId', // Replace with your actual endpoint
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      return response.data;
    } catch (e) {
      rethrow;
    }
  }


  Future<TicketsResponse> getEvents(String token) async {
    try {
      final response = await dio.get(
        '$path/all_event/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final categoriesResponse = await dio.get(
        '$path/ticket-categories/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data['data'].toString());
      final tickets = Tickets.fromJson(response.data['data']);
      final ticketCategories =
      TicketCategories.fromJson(categoriesResponse.data['message']);
      return TicketsResponse(
        categories: ticketCategories,
        data: tickets,
      );
    } on DioException catch (e, trace) {
      debugPrint(e.response!.data.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<EventResponse> promoteEvent(
      String eventId, String token, Map<String, dynamic> data) async {
    try {
      final response = await dio.post(
        '$path/$eventId/promote-event/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return EventResponse.fromJson(response.data);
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

  Future<TicketPurchaseResponse> buyEvent(
      String token, String eventId, Map<String, dynamic> data) async {
    try {
      final response = await dio.post(
        '$path/purchase-ticket/$eventId/buy-ticket/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return TicketPurchaseResponse.fromJson(response.data);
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

  Future<AccountOverview> getAccountOverview(String token) async {
    try {
      final response = await dio.get(
        '$path/account-overview/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      final Map<String, dynamic> account = response.data['message'].isNotEmpty ? response.data['message'][0] : {};
      final AccountOverview accountOverview = AccountOverview.fromJson(account);
      return accountOverview;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<MyEvents> getMyEvents (String token) async {
    try {
      final response = await dio.get(
        '$path/my-events/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      final MyEvents myEvents = MyEvents.fromJson(response.data);
      return myEvents;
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



  Future<List<Event>> findEvent (
      String token, String term) async {
    try {
      final response = await dio.get(
        '$path/dropdown-search/?search=$term',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      List searchedResults = response.data['message'] ?? [];
      List<Event> events = searchedResults.map((event) => Event.fromJson(event)).toList();
      return events;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }



  Future<WithdrawalResponse> requestWithdrawal (
      String token, Map<String, dynamic> data) async {
    try {
      final response = await dio.post(
        '$path/withdraw/withdrawal-request/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return WithdrawalResponse.fromJson(response.data);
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

  Future<EventResponse> getPayoutHistory (
      String token,String eventId, Map<String, dynamic> data) async {
    try {
      final response = await dio.get(
        '$path/withdraw/payout-history/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return EventResponse.fromJson(response.data);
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
}
