
import 'package:flutter_test/flutter_test.dart';
import 'package:lib_api/api/api_lib.dart';

import 'package:dio/dio.dart';
import 'package:lib_api/models/game_details_response_model/game_details_response_model.dart';
import 'package:lib_api/models/join_game_request_model.dart';
import 'package:lib_api/models/login_request_model.dart';
import 'package:lib_api/models/publish_game_request_model.dart';
import 'package:lib_api/models/register_request_model.dart';
import 'package:lib_api/models/register_response_model/register_response_model.dart';
import 'package:lib_api/models/submit_game_request_model.dart';
import 'package:lib_api/models/update_request_model.dart';

void main(){

  late Dio dio;
  late ApiLib api;


  //Один раз прописываем инициализацию для всех тестов
  setUpAll((){
    dio = Dio(BaseOptions(
//------------------ЭТО ВСЁ ЗАУЧИТЬ НАДО!!!!!!!!-------------------
      // Таймауты, чтобы тест не висел вечно, если сервер ляжет
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        // Автоматически подставляем токен во ВСЕ запросы!
        headers: {
          'Accept': 'application/json',
        },
      ),
    );


  // Логируем запросы и ответы в консоль при прогоне тестов
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => print(obj), // Вывод в консоль тестов
      ),
    );

  api = ApiLib(dio);

  });


//---------------------Собственно, сам тест---------------------
  test(
    "Тест авторизации(1 из 11)",()async{

      final response = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );


//-----------Делаем проверку на то, что нам пришло----------
      expect(response, isNotNull);
      expect(response.accessToken, isNotEmpty);


    }
  );
  test(
    "тест регистрации 2/11",()async{

      final response = await api.registerMe(
        RegisterRequestModel(
          email: "test2@ya.ru",
          fullName: "Tesssst",
          password: "12345678",
          phone: "+7999999999999",
          username: "tttest2" 
        )
      );

      expect(response, isNotNull);
      expect(response.accessToken, isNotEmpty);

    }
  );

  test(
    "Тест изменения профиля 3/11",()async{

      final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );

      final response = await api.updateMe(
        "Bearer ${token.accessToken}",
        UpdateRequestModel(
          fullName: "Алиса Петрова"
        )

      );

      expect(response, isNotNull);
      expect(response.email, isNotEmpty);
    }
  );


  test(
    "Тест получения информации о пользователе4/11",()async{



      final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );


      final responce = await api.getUserData(
        "Bearer ${token.accessToken}"
      );



      expect(responce, isNotNull);
      expect(responce.fullName, isNotEmpty);
    }
  );


  test(
    "Тест выхода 5/11",()async{

      final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );

      final response = await api.logout(
        "Bearer ${token.accessToken}"
      );

      expect(response, isNotNull);
    }
  );


  test( 
    "Тест создания игры 6/11",()async{

    final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );


    final responce = await api.publishGame(
      "Bearer ${token.accessToken}",
      PublishGameRequestModel(
          category: "circle",
          description: "Расположите круги по размеру",
          endsAt: "2030-11-20T14:10:00+03:00",
          name: "Матч Circle",
          reminderEnabled: true,
          startsAt: "2030-11-20T14:00:00+03:00",
          winningPoints: 120
      )
      );  

    
    expect(responce, isNotNull);
    expect(responce.category, isNotEmpty);

    }
  );



  test(
    "Тест получения деталей игры 8/11",()async{


      final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );

    final responce = await api.gameDetails(
      "Bearer ${token.accessToken}",
      1
      );

    expect(responce, isNotNull);
    expect(responce.category, isNotEmpty);

    }
  );

  test(

    "Тест подключения к игре 9/11",()async{

      final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );

      final responce = await api.joinGame(
        "Bearer ${token.accessToken}",
        1,
        JoinGameRequestModel(
          reminderEnabled: true
        )
      );

    expect(responce, isNotNull);
    expect(responce.category, isNotEmpty);
    }

  );


  test(
    "Тест полученя статистики 10/11",()async{

      final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );

      final responce = await api.getMyStatistic(
        "Bearer ${token.accessToken}",
      );


      expect(responce, isNotNull);
      expect(responce.timezone, isNotEmpty);

    }


   );

  test(
    "Тест отправки результата 11/11",()async{
      final token = await api.loginIn(
        LoginRequestModel(
          email: "alice@example.ru",
          password: "example-password"
        )
      );

      final responce = await api.submitResult(
        "Bearer ${token.accessToken}",
        12,
        SubmitGameRequestModel(
          action: "surrender"
        )
      );


      expect(responce, isNotNull);
      expect(responce.reason, isNotEmpty);

    }
   );


}

