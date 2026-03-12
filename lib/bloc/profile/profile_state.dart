
import '../../model/profile/profile.dart';

abstract class ProfileState {}

class AuthInitial extends ProfileState {}

class AuthLoading extends ProfileState {}

class AuthLoaded extends ProfileState {
  final ProfileData user;

  AuthLoaded(this.user);
}

class AuthError extends ProfileState {
  final String message;

  AuthError(this.message);
}
