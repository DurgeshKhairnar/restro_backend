
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/features/auth/data/repository/authRepositry.dart';
import 'package:restro/features/auth/presentation/bloc/signUp/auth_event.dart';
import 'package:restro/features/auth/presentation/bloc/signUp/auth_state.dart';



class SignUpBloc extends Bloc<SignUpEvent,SignUpState>{
  final  AuthRepository _respo;
   SignUpBloc(this._respo) : super(SignUpIntial()){

    on<SignUserEvent>((event,emit)async{
        try{
            emit(SignUpLoading());
            final user = await _respo.signupUser(userName: event.userName, password: event.password);
              emit(SignUpSuccess(user));
          
        } on AppException catch (e){
            emit(SignUpFailuer(e.message));
        }catch (_){
             emit(SignUpFailuer('Something went wrong.'));
        }
    });

   }

}