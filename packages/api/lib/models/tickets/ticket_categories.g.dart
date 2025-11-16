// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_categories.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketCategories _$TicketCategoriesFromJson(Map<String, dynamic> json) =>
    TicketCategories(
      festival: (json['Festival'] as num).toInt(),
      concerts: (json['Concerts'] as num).toInt(),
      fashion: (json['Fashion'] as num).toInt(),
      others: (json['Others'] as num).toInt(),
    );

Map<String, dynamic> _$TicketCategoriesToJson(TicketCategories instance) =>
    <String, dynamic>{
      'Festival': instance.festival,
      'Concerts': instance.concerts,
      'Fashion': instance.fashion,
      'Others': instance.others,
    };
