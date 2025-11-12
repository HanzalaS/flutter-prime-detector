import '../data/models/random_number_response.dart';
import '../services/api_service.dart';
import '../services/api_constants.dart';

class RandomNumberRepository {
  final ApiService _apiService;

  RandomNumberRepository(this._apiService);

  Future<RandomNumberResponse> getRandomNumber() async {
    try {
      final response = await _apiService.get(
        endPoint: ApiConstants.randomNumber,
      );
      return RandomNumberResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
