class Note {
  const Note({required this.id, required this.text});

  final String id;
  final String text;

  Note copyWith({String? text}) => Note(id: id, text: text ?? this.text);
}
