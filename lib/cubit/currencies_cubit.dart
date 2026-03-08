import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'currencies_state.dart';

class CurrenciesCubit extends Cubit<CurrenciesState> {
  CurrenciesCubit() : super(CurrenciesInitial(0,''));
  void eventMonye(String type, String text) {
    switch (type) {
      case 'USD':
        emit(CurrenciesEvent(int.parse(text) * 260,'USD'));
      case 'EUR':
        emit(CurrenciesEvent(int.parse(text) * 250,'EUR'));
      case 'SAR':
        emit(CurrenciesEvent(int.parse(text) * 70,'SAR'));
      case 'EGP':
        emit(CurrenciesEvent(int.parse(text) * 50,'EGP'));
    }
  }
}
