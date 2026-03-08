import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial(bigNamesList));
  searchName(String name) {
    List<String> newListNames =
        bigNamesList.where((value) => value.contains(name)).toList();
    emit(SearchLoding(newListNames));
  }
}

const List<String> bigNamesList = [
  "محمد أحمد",
  "سارة علي",
  "ياسين حمزة",
  "ليلى محمود",
  "عمر خالد",
  "فاطمة الزهراء",
  "يوسف إبراهيم",
  "زينب حسن",
  "عبد الله كمال",
  "ريم سعيد",
  "آدم نوح",
  "مريم عثمان",
  "حمزة إدريس",
  "نور الهدى",
  "إياد طارق",
  "هالة منير",
  "سيف الدين",
  "جنى يحيى",
  "باسم فوزي",
  "ندى جلال",
  'جيهان مرسلي'
];
