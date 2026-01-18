import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_task/features/login/logic/cubit/login_states.dart';
class LoginCubit extends Cubit<LoginStates>
{
  LoginCubit():super(InitialState());
  static LoginCubit get(BuildContext context)=>BlocProvider.of(context);
  bool isPassword = false;
  IconData suffixIcon = Icons.visibility_outlined;
  void changeIcon()
  {
    isPassword=!isPassword;
    suffixIcon = isPassword
        ? Icons.visibility_off_outlined
        : Icons.visibility_outlined;
    emit(ChangeVisibilityIcon());
  }
}