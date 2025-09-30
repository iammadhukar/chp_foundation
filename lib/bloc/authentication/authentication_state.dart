import 'package:equatable/equatable.dart';

abstract class AuthenticationState extends Equatable {}

class AuthInit extends AuthenticationState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class AuthLoading extends AuthenticationState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class AuthSuccess extends AuthenticationState {
  final String userId;

  AuthSuccess(this.userId);
  @override
  List<Object?> get props => throw UnimplementedError();
}

class AuthFailure extends AuthenticationState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class AuthLogout extends AuthenticationState {
  @override
  List<Object?> get props => throw UnimplementedError();
}
