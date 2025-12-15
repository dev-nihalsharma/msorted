import 'package:bloc/bloc.dart';
import 'package:msorted/authentication/models/user_model.dart';

class UserCubit extends Cubit<User> {
  UserCubit()
      : super(User(
            id: 0,
            firstName: '',
            lastName: '',
            email: '',
            mobile: '',
            totalBalance: '0',
            spendAvailable: '0',
            isPartner: false));

  void setUser(User user) => emit(user);
  void setSpendAvailable(String spendAvailable) {
    state.spendAvailable = spendAvailable;
    emit(state);
  }

  void clearUser() => emit(User(
      id: 0,
      firstName: '',
      lastName: '',
      email: '',
      mobile: '',
      totalBalance: '0',
      spendAvailable: '0',
      isPartner: false));

  void updateTotalBalance(String totalBalance) {
    state.totalBalance = totalBalance;
    emit(state);
  }

  void updateSpendAvailable(String amount) {
    state.spendAvailable = (double.parse(state.spendAvailable) - double.parse(amount)).toString();
    emit(state);
  }

  void updateName(String firstName, String lastName) {
    state.firstName = firstName;
    state.lastName = lastName;
    emit(state);
  }

  void updateEmail(String email) {
    state.email = email;
    emit(state);
  }

  void updateMobile(String mobile) {
    state.mobile = mobile;
    emit(state);
  }
}
