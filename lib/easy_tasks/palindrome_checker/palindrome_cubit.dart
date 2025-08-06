import 'package:flutter_bloc/flutter_bloc.dart';

class PalindromeState {
  final bool? isPalindrome;
  final String input;

  PalindromeState({required this.input, this.isPalindrome});
}

class PalindromeCubit extends Cubit<PalindromeState> {
  PalindromeCubit() : super(PalindromeState(input: '', isPalindrome: null));

  void check(String input) {
    final cleanedInput = input.toLowerCase();
    final reversed = cleanedInput.split('').reversed.join('');
    emit(PalindromeState(input: input, isPalindrome: cleanedInput == reversed));
  }

  void reset() {
    emit(PalindromeState(input: '', isPalindrome: null));
  }
}
