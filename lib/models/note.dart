class Note {
  const Note({required this.id, required this.text, this.isImportant = false});

  final String id;
  final String text;
  final bool isImportant;

  Note copyWith({String? text, bool? isImportant}) => Note(
        id: id,
        text: text ?? this.text,
        isImportant: isImportant ?? this.isImportant,
      );
}
