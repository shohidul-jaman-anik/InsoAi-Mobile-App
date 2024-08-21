import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileCubit extends Cubit<String>{
  ProfileCubit(): super("");

  setAvatar(String avatar)async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString("selectedAvatar", avatar);
    emit(avatar);
  }

  Future<String> getAvatar()async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    final selectedAvatar = sharedPreferences.getString("selectedAvatar") ??
        "assets/images/person.png";

    emit(selectedAvatar); // Emit the selected avatar path

    return selectedAvatar;
    }

}