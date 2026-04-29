import 'package:dio/dio.dart';
import 'package:lesson03_month04/models/dog_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://pro-api.thedogapi.com/v1/'),
  );

  Future<List<DogModel>> getDogs() async {
    final Response response = await _dio.get(
      'images/search?&page=0&limit=10',
    );
    //final DogModel dogModel = DogModel.fromJson(response.data);
    final List<DogModel> listDogs = [];
    for (var dog in response.data) {
      listDogs.add(DogModel.fromJson(dog));
    }
    return listDogs;
  }
}