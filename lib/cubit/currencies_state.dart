part of 'currencies_cubit.dart';

sealed class CurrenciesState extends Equatable {
  CurrenciesState(this.currencies, this.currenciesType);
  final int currencies;  
  final String currenciesType;

  @override
  List<Object> get props => [currencies];
}

final class CurrenciesInitial extends CurrenciesState {
  CurrenciesInitial(super.currencies, super.currenciesType);
}

final class CurrenciesEvent extends CurrenciesState {
  CurrenciesEvent(super.currencies, super.currenciesType);


}
