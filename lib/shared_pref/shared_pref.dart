import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_for_class/model/user.dart';
 
class SharedPref {
  late SharedPreferences _sharedPreferences;
 
 
  Future addUser (User user) async{
    _sharedPreferences = await SharedPreferences.getInstance();
    _sharedPreferences.setString('username', user.username);
    _sharedPreferences.setString('password', user.password);
  }
 
 
  Future <User> getUser() async{
    _sharedPreferences = await SharedPreferences.getInstance();
    final username = _sharedPreferences.getString('username');
    final password = _sharedPreferences.getString('password');
    return User(
      username: username ?? '',  
      password: password ?? '',
    );
  }
}
 