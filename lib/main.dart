import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_7/cubit/currencies_cubit.dart';

/// Flutter code sample for [DropdownMenu].

const List<String> list = <String>['One', 'Two', 'Three', 'Four'];
void main() => runApp(
  BlocProvider(
    create: (context) => CurrenciesCubit(),
    child: DropdownMenuApp(),
  ),
);

class DropdownMenuApp extends StatelessWidget {
  DropdownMenuApp({super.key});

  final TextEditingController controller = TextEditingController();
  String? selectedCurrency = 'USD';
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:
      // BlocProvider(
      //   create: (context) => CurrenciesCubit(),
      //   child:
      Scaffold(
        appBar: AppBar(title: const Text('DropdownMenu Sample')),
        body: Form(
          child: Column(
            children: [
              Spacer(),
              // Text('كل واحد دينار جزائري يساوي : ${}'),
              Spacer(),
              BlocBuilder<CurrenciesCubit, CurrenciesState>(
                builder: (context, state) {
                  return Text(
                    '${controller.text} DA = ${state.currencies}  ${state.currenciesType} ',
                  );
                },
              ),
              Spacer(),
              DropdownMenu<String>(
                onSelected: (String? value) {
                  selectedCurrency = value;
                },
                initialSelection: list.first,
                dropdownMenuEntries: [
                  DropdownMenuEntry<String>(
                    value: 'USD',
                    label: 'دولار أمريكي (USD)',
                  ),
                  DropdownMenuEntry<String>(value: 'EUR', label: 'يورو (EUR)'),
                  DropdownMenuEntry<String>(
                    value: 'SAR',
                    label: 'ريال سعودي (SAR)',
                  ),
                  DropdownMenuEntry<String>(
                    value: 'EGP',
                    label: 'جنيه مصري (EGP)',
                  ),
                ],
              ),
              Spacer(),
              TextFormField(
                keyboardType: TextInputType.number,
                controller: controller,
              ),
              Spacer(),
              ElevatedButton(
                onPressed: () {
                  context.read<CurrenciesCubit>().eventMonye(
                    selectedCurrency!,
                    controller.text,
                  );
                },
                child: Text('go'),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
      // ),
    );
  }
}
