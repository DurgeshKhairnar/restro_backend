
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/features/auth/data/repository/authRepositry.dart';
import 'package:restro/features/auth/presentation/bloc/forgetPassword/fp_event.dart';
import 'package:restro/features/auth/presentation/bloc/forgetPassword/fp_state.dart';

class ForgetPasswordBloc extends Bloc<ForgetPasswordEvent,ForgetPasswordState>{
    final AuthRepository signInRepo;

    ForgetPasswordBloc(this.signInRepo):super(ForgetInitailState()){
      on<ForgetAddEvent>((event,emit)async{
          try{
              emit(ForgetLoadingState());
             final message = await signInRepo.frogetPassword(userName: event.userName, password: event.password, confrimPassword: event.confrimPassword);
             log('$message');
            //  emit(ForgetSuccessState(message));
          } on AppException catch(e){
              emit(ForgetFailuerState(e.message));
          } catch (_){
             emit(ForgetFailuerState('Somthing went wrong!'));
          }
      });
    }
}