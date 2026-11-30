
import 'package:equatable/equatable.dart';

class ForgetPasswordState extends Equatable{
    const ForgetPasswordState();

    @override
    List<Object> get props => [];
}

class ForgetInitailState extends ForgetPasswordState{}

class ForgetLoadingState extends ForgetPasswordState{}

class ForgetSuccessState extends ForgetPasswordState{
  final String message;
  const ForgetSuccessState(this.message);
}

class ForgetFailuerState extends ForgetPasswordState{
   final String message;
  const ForgetFailuerState(this.message);
}
