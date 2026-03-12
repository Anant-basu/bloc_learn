import 'package:bloc_learn/bloc/profile/profile_event.dart';
import 'package:bloc_learn/bloc/profile/profile_state.dart';
import 'package:bloc_learn/repository/profile_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AuthBloc extends Bloc<FetchUserProfileEvent, ProfileState> {
  final ProfileRepo repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<FetchUserProfileEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        final user = await repository.fetchUserProfile(event.id);
        emit(AuthLoaded(user));
      } catch (e) {
        print('$e');
        emit(AuthError(e.toString()));
      }
    });
  }
}
