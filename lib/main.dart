import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_7/cubit/search_cubit.dart';
import 'package:rxdart/rxdart.dart';

void main() => runApp(
  BlocProvider(
    create: (context) => SearchCubit(),
    child: SearchTheListOfNames(),
  ),
);

class SearchTheListOfNames extends StatefulWidget {
  SearchTheListOfNames({super.key}) {
  }

  @override
  State<SearchTheListOfNames> createState() => _SearchTheListOfNamesState();
}

class _SearchTheListOfNamesState extends State<SearchTheListOfNames> {
  final _textSubject = BehaviorSubject<String>();
  @override
  void initState() {
    super.initState();
    // الاستماع مرة واحدة فقط عند إنشاء الـ Widget
    _textSubject
        .debounceTime(Duration(milliseconds: 300))
        .listen((value) {
      context.read<SearchCubit>().searchName(value);
    });
  }

  @override
  void dispose() {
    _textSubject.close(); // تنظيف الـ Subject لتجنب تسريبات الذاكرة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Form(
          child: Column(
            children: [
              TextFormField(
             onChanged: (value) {
                  _textSubject.add(value); // فقط أرسل القيمة
                },
              ),
              Expanded(
                child: BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, state) {
                    return ListView.builder(
                      itemCount: state.names.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Card(child: Text(state.names[index]));
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
