import 'package:restro/core/network/app_handleError.dart';
import 'package:restro/core/utils/token_storage.dart';
import 'package:restro/features/auth/data/datasources/AuthDataSource.dart';
import 'package:restro/features/auth/data/model/signInModelClass.dart';
import 'package:restro/features/auth/data/model/signUpModel.dart';


class AuthRepository{
  final  AuthDataSource _remote;
  final TokenStorage _token;
  AuthRepository(this._remote,this._token);

  Future<SignInModel> signIn({required String userName,required String password}) async {
      try{
          final result = await _remote.loginUser(userName: userName, password: password);
          await _token.saveToken(accessToken: result.accessToken, refreshToken: result.refreshToken);
          return result;
      }catch (e){
       throw handleError(e);
      }
  
  }

  Future<SignUpModel> signupUser({required String userName,required String password})async{
    try{
      return await _remote.signUser(userName: userName, password: password);
    }catch (e){
      throw  handleError(e);
    }
  }

    Future<dynamic> frogetPassword({required String userName,required String password,required String confrimPassword})async{
    try{
      return await _remote.forgetPassword(userName: userName, password: password,confrimPassword:confrimPassword);
    }catch (e){
      throw handleError(e);
    }
  }
   

}