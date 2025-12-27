import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/repositories/quote_repository.dart';
import '../core/services/quote_service.dart';

import '../features/quotes/mvvm/quote_mvvm_view.dart';
import '../features/quotes/mvvm/quote_view_model.dart';
import '../features/quotes/bloc/quote_bloc.dart';
import '../features/quotes/bloc/quote_bloc_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TP5 – MVVM & BLoC')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Partie 1 : MVVM'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChangeNotifierProvider(
                      create: (_) => QuoteViewModel(
                        QuoteRepository(QuoteService()),
                      )..fetchQuotes(),
                      child: const QuoteMVVMView(),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Partie 2 : BLoC'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider(
                      create: (_) => QuoteBloc(
                        QuoteRepository(QuoteService()),
                      ),
                      child: const QuoteBlocView(),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
