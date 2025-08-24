import 'package:chatapp/domain/constants/cubits/themestates.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Themecubits extends Cubit<Themestates> {
  Themecubits(): super(LightThemeStates());

  void toggleTheme (){
    if(state is LightThemeStates){
      emit(DarkThemeStates());
    }else{
      emit(LightThemeStates());
    }
  }
}