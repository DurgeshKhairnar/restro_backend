
import 'package:equatable/equatable.dart';

class SignInEvent extends Equatable{
  const SignInEvent();

  @override
  List<Object> get props => [];
}

class SignInAddUser extends SignInEvent{
  
  final String userName;
  final String password;
  const SignInAddUser({required this.userName, required this.password});

  @override
  List<Object> get props => [userName,password];

}
