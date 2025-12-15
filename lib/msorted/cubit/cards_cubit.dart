import 'package:bloc/bloc.dart';
import 'package:msorted/msorted/models/cards_model.dart';

class CardsCubit extends Cubit<List<Cards>> {
  CardsCubit() : super([]);

  void setCards(List<Cards> cards) => emit(cards);
  void clearCards() => emit([]);
}
