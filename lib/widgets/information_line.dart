import 'package:flutter/material.dart';

// afficher les informations sur une ligne
class InformationLine extends StatelessWidget {
  const InformationLine({super.key, required this.label, required this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        "$label : ${value ?? "Non renseigné"}",
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
