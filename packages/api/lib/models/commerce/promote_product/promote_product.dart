// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PromoteProduct {
  final int plan;
  final String? user;
  final String? callBackUrl;

  PromoteProduct(
      {required this.plan, required this.user, required this.callBackUrl});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'plan': plan,
      'user': user,
      'callback_url': callBackUrl,
    };
  }

  factory PromoteProduct.fromMap(Map<String, dynamic> map) {
    return PromoteProduct(
      plan: map['plan'] as int,
      user: map['user'] != null ? map['user'] as String : null,
      callBackUrl:
          map['callback_url'] != null ? map['callback_url'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PromoteProduct.fromJson(String source) =>
      PromoteProduct.fromMap(json.decode(source) as Map<String, dynamic>);
}
