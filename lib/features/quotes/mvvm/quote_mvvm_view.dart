import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'quote_view_model.dart';

class QuoteMVVMView  extends StatelessWidget {
  const QuoteMVVMView ({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuoteViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Zen Quotes')),
      body: Builder(
        builder: (context) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.error != null) {
            return Center(child: Text(viewModel.error!));
          }

          return ListView.builder(
            itemCount: viewModel.quotes.length,
            itemBuilder: (context, index) {
              final quote = viewModel.quotes[index];
              return ListTile(
                title: Text(quote.text),
                subtitle: Text('- ${quote.author}'),
              );
            },
          );
        },
      ),
    );
  }
}
