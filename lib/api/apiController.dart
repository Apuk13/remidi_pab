import 'package:dio/dio.dart';

//Diya Putri Kinanti 1462300202
class ApiController {
  Future<List<dynamic>> getdatas() async {
    final response = await Dio().get(
      'https://api.spaceflightnewsapi.net/v4/articles/?limit=20',
    );

    final datas = response.data['results'];

    return datas;
  }
}
