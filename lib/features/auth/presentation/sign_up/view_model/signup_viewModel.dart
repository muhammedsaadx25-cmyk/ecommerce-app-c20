import 'package:ecommerce_app/features/auth/data/models/register_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class RegisterViewModel extends Cubit<RegisterState> {
  RegisterUseCase registerUseCase;

  RegisterViewModel({required this.registerUseCase}) : super(RegisterInitial());

  void register(RegisterRequest request) async {
    emit(RegisterLoading());
    var result = await registerUseCase.invoke(request);
    result.fold((user) {
      emit(RegisterSuccess(user: user));
    }, (message) {
      emit(RegisterError(message: message));
    });
  }
}

sealed class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterSuccess extends RegisterState {
  RegisterEntity user;

  RegisterSuccess({required this.user});
}

class RegisterLoading extends RegisterState {
  String? message;

  RegisterLoading({this.message});
}

class RegisterError extends RegisterState {
  String message;

  RegisterError({required this.message});
}
