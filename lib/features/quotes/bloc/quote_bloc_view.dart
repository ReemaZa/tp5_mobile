import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'quote_bloc.dart';
import 'quote_event.dart';
import 'quote_state.dart';

class QuoteBlocView extends StatelessWidget {
  const QuoteBlocView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Zen Quotes - BLoC')),
      body: BlocBuilder<QuoteBloc, QuoteState>(
        builder: (context, state) {
          if (state is QuoteLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is QuoteLoaded) {
            return ListView.builder(
              itemCount: state.quotes.length,
              itemBuilder: (context, index) {
                final quote = state.quotes[index];
                return ListTile(
                  title: Text(quote.text),
                  subtitle: Text('- ${quote.author}'),
                );
              },
            );
          }

          if (state is QuoteError) {
            return Center(child: Text(state.message));
          }

          // état initial
          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<QuoteBloc>().add(FetchQuotesEvent());
              },
              child: const Text('Charger les citations'),
            ),
          );
        },
      ),
    );
  }
}
