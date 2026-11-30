
import 'package:equatable/equatable.dart';
import 'package:restro/features/auth/data/model/signInModelClass.dart';

class SignInAuthState extends Equatable{
  const SignInAuthState();

  @override
  List<Object> get props => [];
}

class SignInInital extends SignInAuthState{}

class SignInLoading extends SignInAuthState{}

class SignInSuccess extends SignInAuthState{
  
  final SignInModel user;
  const SignInSuccess(this.user);

  @override
  List<Object> get props => [user];

}

class SignInFailuer extends SignInAuthState{
  
  final String message;
  const SignInFailuer(this.message);

  @override
  List<Object> get props => [message];

}