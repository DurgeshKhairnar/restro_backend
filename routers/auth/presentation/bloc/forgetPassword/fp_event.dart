
import 'package:equatable/equatable.dart';

class ForgetPasswordEvent extends Equatable{
    const ForgetPasswordEvent();

    @override
    List<Object> get props => [];
}

class ForgetAddEvent extends ForgetPasswordEvent{
  final String userName;
  final String password;
  final String confrimPassword;

 const ForgetAddEvent({required this.userName , required this.password,required this.confrimPassword});

  @override
  List<Object> get props => [userName,password,confrimPassword];
}
