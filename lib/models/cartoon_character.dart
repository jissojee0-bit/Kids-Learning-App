//cartoon character models in the app

import 'package:flutter/material.dart';

class CartoonCharacter {
  final String name;
  final String emoji;
  final Color color;
  final List<String> phrases;
  final double jumpHeight;
  final Duration animationDuration;

  CartoonCharacter({
    required this.name,
    required this.emoji,
    required this.color,
    required this.phrases,
    this.jumpHeight =50.0,
     this.animationDuration=const Duration(milliseconds: 500),
  });

}
class CartoonCharacters {
  // Bunny - Cute and encouraging
  static final CartoonCharacter bunny = CartoonCharacter(
    name: 'Bunny',
    emoji: '🐰',
    color: const Color(0xFFFFB6C1), // Light pink
    phrases: ['Hop hop!', 'Let\'s learn!', 'You\'re doing great!', 'So smart!'],
    jumpHeight: 60,
  );

  // Duck - Playful and fun
  static final CartoonCharacter duck = CartoonCharacter(
    name: 'Duck',
    emoji: '🦆',
    color: const Color(0xFFFFD700), // Gold
    phrases: ['Quack quack!', 'Wonderful!', 'Keep going!', 'Amazing!'],
    jumpHeight: 50,
  );

  // Tweety - Energetic and positive
  static final CartoonCharacter tweety = CartoonCharacter(
    name: 'Tweety',
    emoji: '🐦',
    color: const Color(0xFFFFEB3B), // Yellow
    phrases: ['Tweet tweet!', 'I love it!', 'You\'re the best!', 'So fun!'],
    jumpHeight: 55,
  );

  // Panda - Calm and supportive
  static final CartoonCharacter panda = CartoonCharacter(
    name: 'Panda',
    emoji: '🐼',
    color: const Color(0xFFE0E0E0), // Light grey
    phrases: ['Hello there!', 'Great job!', 'Keep trying!', 'Awesome!'],
    jumpHeight: 45,
  );

  // Fox - Clever and encouraging
  static final CartoonCharacter fox = CartoonCharacter(
    name: 'Fox',
    emoji: '🦊',
    color: const Color(0xFFFF8A65), // Light orange
    phrases: ['Yay!', 'You rock!', 'So clever!', 'Fantastic!'],
    jumpHeight: 55,
  );
    static List<CartoonCharacter> getAll() {
    return [bunny, duck, tweety, panda, fox];
  }

  // Get a random character
  static CartoonCharacter getRandom() {
    final all = getAll();
    return all[DateTime.now().millisecondsSinceEpoch % all.length];
  }

  // Get character by name
  static CartoonCharacter? getByName(String name) {
    return getAll().firstWhere(
      (char) => char.name.toLowerCase() == name.toLowerCase(),
      orElse: () => bunny,
    );
  }
}