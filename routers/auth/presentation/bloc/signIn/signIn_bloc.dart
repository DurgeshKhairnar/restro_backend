

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/features/auth/data/model/signInModelClass.dart';
import 'package:restro/features/auth/data/repository/authRepositry.dart';
import 'package:restro/features/auth/presentation/bloc/signIn/signIn_event.dart';
import 'package:restro/features/auth/presentation/bloc/signIn/signIn_state.dart';


class SignInBloc extends Bloc<SignInEvent,SignInAuthState>{
  final AuthRepository signInRepo;
  SignInBloc(this.signInRepo) : super(SignInInital()){
    on<SignInAddUser>((event, emit)async {
        try{
            emit(SignInLoading());
        SignInModel? user = await signInRepo.signIn(userName: event.userName, password: event.password);

            emit(SignInSuccess(user));
        } on AppException catch (e){
              emit(SignInFailuer(e.message));
        } catch (_){
          emit(SignInFailuer('Something went wrong.'));
        }
    },);
  }

}