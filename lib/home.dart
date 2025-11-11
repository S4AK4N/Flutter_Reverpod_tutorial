import 'package:first_app/joke.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Random Joke generator')),
      body: SizedBox.expand(
        child: Consumer(
          builder: (context, ref, _) {
            final randomJoke = ref.watch(randomJokeProvider);
            return Stack(
              alignment: Alignment.center,
              children: [
                randomJoke.when(
                  data: (joke) => SelectableText(
                    '${joke.setup}\n\n${joke.punchline}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24),
                  ),
                  loading: () => const CircularProgressIndicator(),
                  error: (error, stack) => Text('Error: $error'),
                ),
                Positioned(
                  bottom: 50,
                  child: ElevatedButton(
                    onPressed: () => ref.invalidate(randomJokeProvider),
                    child: const Text('New Joke'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
