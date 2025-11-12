import 'dart:async';
import 'package:get/get.dart';
import '../../../respositories/random_number_repository.dart';
import '../../../services/app_preferences.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/helper_functions.dart';

class HomeController extends GetxController {
  final currentTime = ''.obs;
  final currentDate = ''.obs;

  Timer? _timer;
  Timer? _apiTimer;
  final RandomNumberRepository _repository;

  DateTime? _lastPrimeTime;

  HomeController(this._repository);

  @override
  void onInit() {
    super.onInit();
    _initializeApp();
    _startClock();
    _startApiCalls();
  }

  Future<void> _initializeApp() async {
    await _loadLastPrimeTime();
  }

  @override
  void onClose() {
    _timer?.cancel();
    _apiTimer?.cancel();
    super.onClose();
  }

  void _startClock() {
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  void _startApiCalls() {
    _apiTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      _checkForPrimeNumber();
    });
  }

  void _updateTime() {
    final now = DateTime.now();
    currentTime.value = HelperFunctions.formatClock(now);
    currentDate.value = HelperFunctions.formatDateWeek(now);
  }

  Future<void> _checkForPrimeNumber() async {
    try {
      final response = await _repository.getRandomNumber();
      if (response.data.isNotEmpty) {
        final number = response.data.first;
        if (HelperFunctions.isPrime(number)) {
          _handlePrimeNumber(number);
        }
      }
    } catch (e) {
      print('API Error: $e');
    }
  }

  void _handlePrimeNumber(int primeNumber) {
    final now = DateTime.now();
    final timeElapsed = _calculateTimeElapsed(now);

    _lastPrimeTime = now;
    _saveLastPrimeTime();

    Get.toNamed(
      Routes.PRIME_NOTIFICATION,
      arguments: {'primeNumber': primeNumber, 'timeElapsed': timeElapsed},
    );
  }

  String _calculateTimeElapsed(DateTime currentTime) {
    if (_lastPrimeTime == null) {
      return '0 seconds';
    }
    return HelperFunctions.elapsedString(_lastPrimeTime!, currentTime);
  }

  Future<void> _loadLastPrimeTime() async {
    _lastPrimeTime = await AppPreferences.getLastPrimeTime();
  }

  Future<void> _saveLastPrimeTime() async {
    if (_lastPrimeTime != null) {
      await AppPreferences.saveLastPrimeTime(_lastPrimeTime!);
    }
  }
}
