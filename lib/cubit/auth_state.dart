// lib/features/auth/cubit/auth_state.dart

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String role; // teacher أو student
  AuthSuccess({required this.role});
}

class AuthFailure extends AuthState {
  final String message;
  AuthFailure({required this.message});
}
