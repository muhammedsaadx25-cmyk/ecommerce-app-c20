import 'package:ecommerce_app/features/auth/data/models/login_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/login_entity.dart';
import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class SignInViewModel extends Cubit<SignInState>{
  SignInViewModel({required this.loginUseCase}):super(SignInInitialState());
  LoginUseCase loginUseCase;
  void login(LoginRequest request)async{
    emit(SignInLoadingState());
  var result =  await  loginUseCase.invoke(request);
  result.fold((user){
    emit(SignInSuccessState(user: user));
  }, (message){
    emit(SignInErrorState(message: message));
  });

  }

}


sealed class SignInState{}
class SignInInitialState extends SignInState{}
class SignInSuccessState extends SignInState{
  LoginEntity user;
  SignInSuccessState({required this.user});
}

class  SignInLoadingState extends SignInState{
  String? message;
  SignInLoadingState({ this.message});
}

class  SignInErrorState extends SignInState{
  String? message;
  SignInErrorState({required this.message});
}

