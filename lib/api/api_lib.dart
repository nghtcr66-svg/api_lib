import 'package:dio/dio.dart' hide Headers;
import 'package:lib_api/models/game_details_response_model/game_details_response_model.dart';
import 'package:lib_api/models/join_game_request_model.dart';
import 'package:lib_api/models/join_game_response_model/join_game_response_model.dart';
import 'package:lib_api/models/publish_game_request_model.dart';
import 'package:lib_api/models/publish_game_response_model/publish_game_response_model.dart';
import 'package:lib_api/models/register_request_model.dart';
import 'package:lib_api/models/register_response_model/register_response_model.dart';
import 'package:lib_api/models/submit_game_request_model.dart';
import 'package:lib_api/models/submit_game_responce_model.dart';
import 'package:lib_api/models/update_request_model.dart';
import 'package:lib_api/models/update_response_model.dart';
import 'package:lib_api/models/user_data_response_model.dart';
import 'package:lib_api/models/user_statistic_responce_model/user_statistic_responce_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:lib_api/models/login_request_model.dart';
import 'package:lib_api/models/login_response_model/login_response_model.dart';

part "api_lib.g.dart";

@Headers(<String, dynamic>{'Accept': 'application/json'})
@RestApi(baseUrl: 'https://imech.hr.skillmad.ru/api')
abstract class ApiLib {
  factory ApiLib(Dio dio, {String baseUrl}) = _ApiLib;

  @POST('/v1/auth/login')
  Future<LoginResponseModel> loginIn(@Body() LoginRequestModel body);

  @POST("/v1/auth/register")
  Future<RegisterResponseModel> registerMe(@Body() RegisterRequestModel body);

  @PATCH("/v1/users/me")
  Future<UpdateResponseModel> updateMe(
    @Header("Authorization") String token,
    @Body() UpdateRequestModel body,
  );

  @GET("/v1/users/me")
  Future<UserDataResponseModel> getUserData(
    @Header("Authorization") String token,
  );

  @POST("/v1/auth/logout")
  Future<dynamic> logout(@Header("Authorization") String token);

  @POST("/v1/games")
  Future<PublishGameResponseModel> publishGame(
    @Header("Authorization") String token,
    @Body() PublishGameRequestModel body,
  );

  @GET("/v1/games/{game_id}")
  Future<GameDetailsResponseModel> gameDetails(
    @Header("Authorization") String token,
    @Path("game_id") double game_id,
  );

  @POST("/v1/games/{game_id}/join")
  Future<JoinGameResponseModel> joinGame(
    @Header("Authorization") String token,
    @Path("game_id") double game_id,
    @Body() JoinGameRequestModel body,
  );

  @GET("/v1/users/me/statistics")
  Future<UserStatisticResponceModel> getMyStatistic(
    @Header("Authorization") String token,
  );

  @POST("/v1/games/{game_id}/result")
  Future<SubmitGameResponceModel> submitResult(
    @Header("Authorization") String token,
    @Path("game_id") double game_id,
    @Body() SubmitGameRequestModel body,
  );
}
