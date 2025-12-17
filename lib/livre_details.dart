import 'livre.dart';
import 'package:flutter/material.dart';

class LivreDetails extends StatelessWidget {
  LivreDetails({super.key, required this.livre});
  final Livre livre;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(livre.nom)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              livre.nom,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Auteur: ${livre.auteur}',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              this.livre.detail,
              style: TextStyle(fontSize: 14),
            )
            
            ],
            
        ),
      ),
    );
  }
}