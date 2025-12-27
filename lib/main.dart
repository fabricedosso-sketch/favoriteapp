import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favoriteapp/vue/endroits_interface.dart';

void main() {
  runApp(
     const ProviderScope(
      child: MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion des endroits favoris',
      theme: ThemeData(  
        primarySwatch: Colors.amber,
        useMaterial3: true,
      ),
      home: const EndroitsInterface(),
    );
  }
}
