import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'refresh_access_token_response.g.dart';

@JsonSerializable()
class RefreshAccessTokenResponse extends Equatable {
  const RefreshAccessTokenResponse({
    required this.accessToken,
  });

  factory RefreshAccessTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$RefreshAccessTokenResponseFromJson(json);

  @JsonKey(name: 'accessToken')
  final String accessToken;

  Map<String, dynamic> toJson() => _$RefreshAccessTokenResponseToJson(this);

  @override
  List<Object?> get props => [accessToken];
}
