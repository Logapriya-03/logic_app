import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'palindrome_cubit.dart';

class PalindromeChecker extends StatelessWidget {
  const PalindromeChecker({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PalindromeCubit(),
      child: const PalindromeCheckerView(),
    );
  }
}

class PalindromeCheckerView extends StatefulWidget {
  const PalindromeCheckerView({super.key});

  @override
  State<PalindromeCheckerView> createState() => _PalindromeCheckerViewState();
}

class _PalindromeCheckerViewState extends State<PalindromeCheckerView> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _checkPalindrome(BuildContext context) {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      context.read<PalindromeCubit>().check(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Palindrome Checker')),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Enter a word...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              ),
              onSubmitted: (_) => _checkPalindrome(context),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _checkPalindrome(context),
              child: const Text('Check'),
            ),
            const SizedBox(height: 20),
            BlocBuilder<PalindromeCubit, PalindromeState>(
              builder: (context, state) {
                if (state.input.isEmpty || state.isPalindrome == null) {
                  return const SizedBox.shrink();
                }
                return Text(
                  state.isPalindrome!
                      ? '${state.input} is a palindrome'
                      : '${state.input} is not a palindrome',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
