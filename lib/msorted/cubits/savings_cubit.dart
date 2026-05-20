import 'package:bloc/bloc.dart';
import 'package:msorted/msorted/models/savings_model.dart';

class OnGoingSavingsCubit extends Cubit<List<Savings>> {
  OnGoingSavingsCubit() : super([]);

  void setSavings(List<Savings> savings) => emit(savings);
  void clearSavings() => emit([]);

  void updateSavings(Savings savings) {
    final index = state.indexWhere((s) => s.id == savings.id);
    if (index == -1) {
      // If the savings item does not exist, we can add it
      emit([...state, savings]);
      return;
    }
    // If it exists, we update the existing item
    final updatedSavings = List<Savings>.from(state);
    updatedSavings[index] = Savings(
      id: savings.id,
      savingTitle: savings.savingTitle,
      targetAmount: savings.targetAmount,
      targetDate: savings.targetDate,
      targetAchived: savings.targetAchived,
      monthlyContri: savings.monthlyContri,
      isCompleted: savings.isCompleted,
      dueDate: savings.dueDate,
      createdAt: savings.createdAt,
    );
    emit(updatedSavings);
  }
}

class AllSavingsCubit extends Cubit<List<Savings>> {
  AllSavingsCubit() : super([]);

  void setSavings(List<Savings> savings) => emit(savings);
  void clearSavings() => emit([]);

  void updateSavings(Savings savings) {
    final index = state.indexWhere((s) => s.id == savings.id);
    if (index == -1) {
      // If the savings item does not exist, we can add it
      emit([...state, savings]);
      return;
    }
    // If it exists, we update the existing item
    final updatedSavings = List<Savings>.from(state);
    updatedSavings[index] = Savings(
      id: savings.id,
      savingTitle: savings.savingTitle,
      targetAmount: savings.targetAmount,
      targetDate: savings.targetDate,
      targetAchived: savings.targetAchived,
      monthlyContri: savings.monthlyContri,
      isCompleted: savings.isCompleted,
      dueDate: savings.dueDate,
      createdAt: savings.createdAt,
    );
    emit(updatedSavings);
  }
}
