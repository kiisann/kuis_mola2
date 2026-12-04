import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

enum UserStatus { loading, loaded, error }

class UserProvider extends ChangeNotifier {
  UserProvider(this._service);

  final UserService _service;
  UserStatus _status = UserStatus.loading;
  List<UserModel> _users = const [];
  String _errorMessage = '';
  bool _fetching = false;

  UserStatus get status => _status;
  List<UserModel> get users => _users;
  String get errorMessage => _errorMessage;

  Future<void> fetchUsers() async {
    if (_fetching) return;
    _fetching = true;
    _status = UserStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = List.unmodifiable(await _service.fetchUsers());
      _status = UserStatus.loaded;
    } on UserServiceException catch (error) {
      _errorMessage = error.message;
      _status = UserStatus.error;
    } finally {
      _fetching = false;
      notifyListeners();
    }
  }
}
