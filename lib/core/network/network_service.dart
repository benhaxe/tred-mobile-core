import 'package:rxdart/rxdart.dart';

class NetworkService {
  final BehaviorSubject<bool> _isOnlineSubject = BehaviorSubject<bool>.seeded(
    true,
  );

  Stream<bool> get isOnlineStream => _isOnlineSubject.stream;
  bool get isOnline => _isOnlineSubject.value;

  void updateNetworkStatus(bool isOnline) {
    _isOnlineSubject.add(isOnline);
  }

  void dispose() {
    _isOnlineSubject.close();
  }
}
