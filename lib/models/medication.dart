class Medication {
  final String id;
  final String name;
  final String time;
  final int compartment;
  final bool isTaken;

  const Medication({
    required this.id,
    required this.name,
    required this.time,
    required this.compartment,
    this.isTaken = false,
  });

  Medication copyWith({bool? isTaken}) {
    return Medication(
      id: id,
      name: name,
      time: time,
      compartment: compartment,
      isTaken: isTaken ?? this.isTaken,
    );
  }
}
