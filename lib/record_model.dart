class Record {
  final String name;
  final String time;

  Record({required this.name, required this.time});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'time': time,
    };
  }

  factory Record.fromMap(Map<String, dynamic> map) {
    return Record(
      name: map['name'],
      time: map['time'],
    );
  }
}
