import 'package:equatable/equatable.dart';
import 'package:restro/features/auth/data/model/signUpModel.dart';


abstract class SignUpState extends Equatable{
    const SignUpState();

    @override
    List<Object?> get props => [];
}

class SignUpIntial extends SignUpState{}

class SignUpLoading extends SignUpState{}

class SignUpSuccess extends SignUpState{
    final SignUpModel user;

    const SignUpSuccess(this.user);
    
     @override
    List<Object?> get props => [user];
}

class SignUpFailuer extends SignUpState{
    final String message;

    const SignUpFailuer(this.message);
      @override
    List<Object?> get props => [message];
}