import 'package:flutter/material.dart';

// widget pour afficher la note personnelle
class PersonalNote extends StatefulWidget {
  const PersonalNote({super.key, required this.initialNote});

  final String? initialNote;

  @override
  State<PersonalNote> createState() => _PersonalNoteState();
}

class _PersonalNoteState extends State<PersonalNote> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialNote ?? "",
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Note personnelle"),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 3,
        decoration: const InputDecoration(hintText: "Ajouter une note..."),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Annuler"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text("Enregistrer"),
        ),
      ],
    );
  }
}
