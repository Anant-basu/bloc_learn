import 'package:bloc_learn/model/login/login_response.dart';
import 'package:bloc_learn/utils/app_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/auth_repo.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc(this.authRepository) : super(LoginInitial()) {
    on<LoginButtonPressed>(_onLoginPressed);
  }

  Future<void> _onLoginPressed(
      LoginButtonPressed event,
      Emitter<LoginState> emit,
      ) async {
    emit(LoginLoading());
    try {
      final response = await authRepository.login(
        email: event.email,
        password: event.password,
      );

      await AppStorage.saveLoginData(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
        name: response.username,
        id: response.id,
        imageUrl: response.image,
      );
      emit(LoginSuccess(response));
    } catch (e) {
      emit(LoginFailure("Invalid email or password"));
    }
  }
}
