import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeservice/features/auth/data/auth_service/auth_service.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  AuthService authService = AuthService();
  Future<UserCredential?> registernewuser(
    String email,
    String name,
    String password,
  ) async {
    try {
      emit(RegisterLoadingState());
      UserCredential? userCredential = await AuthService.registernewuser(
        email: email,
        name: name,
        password: password,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
    emit(RegisterErrorState());
  }
}
