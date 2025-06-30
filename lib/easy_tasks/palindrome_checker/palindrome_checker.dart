import 'package:flutter/material.dart';

class PalindromeChecker extends StatefulWidget {
  const PalindromeChecker({super.key});

  @override
  State<PalindromeChecker> createState() => _PalindromeCheckerState();
}

class _PalindromeCheckerState extends State<PalindromeChecker> {
  final _palindromeController = TextEditingController();

  bool isPalindrome = false;

  String reverseWord(String result) {
    final splitResult = result.split('');
    return splitResult.reversed.join('').toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Palindrome Checker'),),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _palindromeController,
              decoration: InputDecoration(
                hintText: 'Enter a word...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              ),
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                final result = reverseWord(_palindromeController.text);
                setState(() {
                  isPalindrome =
                      (result == _palindromeController.text.toLowerCase());
                });
              },
              child: Text('Check'),
            ),
            SizedBox(height: 20.0),
            if (_palindromeController.text.isNotEmpty)
              Text(
                isPalindrome
                    ? '${_palindromeController.text} is a palindrome'
                    : '${_palindromeController.text} is not a palindrome',
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _palindromeController.dispose();
  }
}
