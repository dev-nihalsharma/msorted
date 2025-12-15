import 'package:bloc/bloc.dart';
import 'package:msorted/authentication/models/token_model.dart';

class TokenCubit extends Cubit<Token> {
  TokenCubit() : super(Token(access: '', refresh: ''));

  void setToken(Token token) => emit(token);
  void clearToken() => emit(Token(access: '', refresh: ''));
}
