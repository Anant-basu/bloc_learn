abstract class AuthEvent {}

class FetchUserProfileEvent extends AuthEvent {
  final int id;

  FetchUserProfileEvent(this.id);
}
