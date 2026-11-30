
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/auth/data/model/signInModelClass.dart';
import 'package:restro/features/auth/data/model/signUpModel.dart';



class AuthDataSource{
  final DioClient _client;
  AuthDataSource(this._client);

  Future<SignInModel> loginUser({required String userName,required String password})async{
      final response = await _client.post(ApiConstant.login,data:{
        'userName':userName,
        'password':password
      });
      if(response.statusCode == 201 || response.statusCode == 200){
        log('${response.data}');
        final data = response.data;
        return SignInModel.fromJson(data);
      } 
      return throw AppException('Login failed. Please try again.');  
  }

   Future<SignUpModel> signUser({required String userName,required String password}) async{
    final res = await _client.post(ApiConstant.signup,data:{
      'userName':userName,
      'password':password
    },options: Options(
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),);
    if(res.statusCode == 201 || res.statusCode == 200){
      log('${res.data}');
      final data = res.data ?? Map<String,dynamic>;
      return SignUpModel.fromJson(data);
    }
    return throw AppException('SinUp failed. Please try again.');
  }

  Future<dynamic> forgetPassword({required String userName,required String password,required String confrimPassword})async{
    final res = await _client.post(ApiConstant.forgetPassword,data:{
      'userName':userName,
      'password':password,
      'confrimPassword':confrimPassword
    });
    if(res.statusCode == 201 || res.statusCode == 200){
      log('${res.data}');
    }
    return throw AppException('Forget Password failed. Please try again.');
  }

}