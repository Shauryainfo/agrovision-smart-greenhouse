import '../../pigeon.dart';

class UserService {
  final UserApi _userApi = UserApi();

  Future<UserDetails> registerUser(UserDetails user) async {
    try {
      final registeredUser = await _userApi.registerUser(user);
      print('UserService.registerUser received: \$registeredUser');
      if (registeredUser == null) {
        throw Exception('User registration failed');
      }
      return registeredUser;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserDetails> getUserDetails(String userId) async {
    try {
      final userDetails = await _userApi.getUserDetails(userId);
      if (userDetails == null) {
        throw Exception('User data is missing');
      }
      return userDetails;
    } catch (e) {
      rethrow;
    }
  }
}
