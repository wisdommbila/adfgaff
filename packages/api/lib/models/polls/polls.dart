import 'package:api/models/polls/creator.dart';
import 'package:api/models/polls/paystack.dart';
import 'package:api/models/polls/poll_option.dart';
import 'package:json_annotation/json_annotation.dart';

part 'polls.g.dart';

@JsonSerializable()
class Polls {
  final int id;
  final List<PollOption> options;
  final String question;
  @JsonKey(name: 'is_paid')
  final bool isPaid;
  @JsonKey(name: 'is_closed')
  final bool isClosed;
  final String amount;
  @JsonKey(name: 'poll_type')
  final String pollType;
  @JsonKey(name: 'poll_access', defaultValue: '')
  final String pollAccess;
  @JsonKey(name: 'close_time')
  final String closeTime;
  @JsonKey(name: 'media_file', defaultValue: '')
  final String mediaFile;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final Creator creator;
  @JsonKey(name: 'total_votes')
  final int totalVotes;
  @JsonKey(defaultValue: 0)
  final int views;
  @JsonKey(fromJson: getPaystackFromJson)
  final Paystack? paystack;

  Polls(
      {required this.id,
      required this.options,
      required this.question,
      required this.isPaid,
      required this.isClosed,
      required this.amount,
      required this.pollType,
      required this.pollAccess,
      required this.closeTime,
      required this.mediaFile,
      required this.createdAt,
      required this.updatedAt,
      required this.creator,
      required this.totalVotes,
        required this.views,
        this.paystack,
      });

  factory Polls.fromJson(Map<String, dynamic>? json) =>
      _$PollsFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$PollsToJson(this);
}

Paystack? getPaystackFromJson (value) {
  if(value != null){
    Map<String, dynamic> paymentInfo = value[1]['data'];
    return Paystack.fromJson(paymentInfo);
  }
  return null;
}
