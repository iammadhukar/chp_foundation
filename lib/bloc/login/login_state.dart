import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable {}

class LoginInit extends LoginState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class LoginLoading extends LoginState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class OtpSent extends LoginState {
  final String verificationCode;

  OtpSent(this.verificationCode);
  @override
  List<Object?> get props => throw UnimplementedError();
}

class OtpSentError extends LoginState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class OtpReceived extends LoginState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class VarifyingOtp extends LoginState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class LoginSuccess extends LoginState {
  final String userId;

  LoginSuccess(this.userId);
  @override
  List<Object?> get props => throw UnimplementedError();
}

class LoginFailure extends LoginState {
  @override
  List<Object?> get props => throw UnimplementedError();
}
